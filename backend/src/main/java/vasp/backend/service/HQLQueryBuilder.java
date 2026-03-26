package vasp.backend.service;

import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Component
public class HQLQueryBuilder {

    protected String fromEntity;
    protected String alias;
    private final List<String> selectFields = new ArrayList<>();
    protected List<String> whereClauses = new ArrayList<>();
    protected List<String> joinClauses = new ArrayList<>();


    public enum JoinType {
        LEFT("LEFT JOIN"),
        RIGHT("RIGHT JOIN"),
        INNER("INNER JOIN");

        private final String value;

        JoinType(String value) {
            this.value = value;
        }

        public String get() {
            return value;
        }
    }


    private boolean distinct = false;

    public HQLQueryBuilder select(String... fields){
        Collections.addAll(this.selectFields, fields);
        return this;
    }


    public HQLQueryBuilder fields(String... fields) {
        Collections.addAll(this.selectFields, fields);
        return this;
    }
    public HQLQueryBuilder distinct() {
        this.distinct = true;
        return this;
    }

    public HQLQueryBuilder from(String alias) {
        this.fromEntity = alias;
        return this;
    }

    public HQLQueryBuilder from(String  entity,String alias) {
        this.fromEntity = entity;
        this.alias = alias;
        return this;
    }

    public HQLQueryBuilder join(JoinType joinType, String entity, String alias, String condition) {
        joinClauses.add(joinType.get()  + " " + entity + " " + alias + " ON " + condition);
        return this;
    }

    public HQLQueryBuilder join(String entity, String alias, String condition) {
        return join(JoinType.INNER, entity, alias, condition);
    }


    public HQLQueryBuilder where(String condition) {
        whereClauses.add(condition);
        return this;
    }

    public String build() {
        StringBuilder hql = new StringBuilder();

        hql.append("SELECT ");
        if (distinct) {
            hql.append("DISTINCT ");
        }

        if (selectFields != null && !selectFields.isEmpty()) {
            hql.append(String.join(", ", selectFields));
        } else {
            hql.append("*");
        }

        hql.append(" FROM ").append(fromEntity);
        if (alias != null && !alias.isEmpty()) {
            hql.append(" ").append(alias);
        }

        // Add JOIN clauses
        if (!joinClauses.isEmpty()) {
            for (String join : joinClauses) {
                hql.append(" ").append(join);
            }
        }
        if (!whereClauses.isEmpty()) {
            hql.append(" WHERE ");
            hql.append(String.join(" ", whereClauses));
        }

        return hql.toString();
    }
}
