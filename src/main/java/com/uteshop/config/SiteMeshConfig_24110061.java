package com.uteshop.config;

import org.sitemesh.builder.SiteMeshFilterBuilder;
import org.sitemesh.config.ConfigurableSiteMeshFilter;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SiteMeshConfig_24110061 {

    @Bean
    public FilterRegistrationBean<ConfigurableSiteMeshFilter> siteMeshFilter() {
        FilterRegistrationBean<ConfigurableSiteMeshFilter> filter = new FilterRegistrationBean<>();
        filter.setFilter(new ConfigurableSiteMeshFilter() {
            @Override
            protected void applyCustomConfiguration(SiteMeshFilterBuilder builder) {
                builder.addDecoratorPath("/admin", "admin.jsp")
                       .addDecoratorPath("/admin/*", "admin.jsp")
                       .addDecoratorPath("/*", "user.jsp")
                       .addExcludedPath("/css/*")
                       .addExcludedPath("/js/*")
                       .addExcludedPath("/images/*")
                       .addExcludedPath("/images/**")
                       .addExcludedPath("/ws-chat/*")
                       .addExcludedPath("/ws-chat/**")
                       .addExcludedPath("/api/*")
                       .addExcludedPath("/api/**")
                       .addExcludedPath("/WEB-INF/*");
            }
        });
        filter.addUrlPatterns("/*");
        filter.setOrder(1);
        return filter;
    }
}
