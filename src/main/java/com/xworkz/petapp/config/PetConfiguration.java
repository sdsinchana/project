package com.xworkz.petapp.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.orm.jpa.vendor.HibernateJpaVendorAdapter;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

import javax.sql.DataSource;
import java.util.Properties;

@Configuration
@ComponentScan(basePackages = "com.xworkz.petapp")
@EnableWebMvc
public class PetConfiguration implements WebMvcConfigurer {

    //For UI
    @Bean
    public ViewResolver getViewResolver(){
        InternalResourceViewResolver viewResolver=new InternalResourceViewResolver("/",".jsp");
//        viewResolver.setSuffix(".jsp");
//        viewResolver.setPrefix("/");
        return  viewResolver;
    }

    //For Database
    @Bean
    public DataSource dataSource(){
        DriverManagerDataSource ds = new DriverManagerDataSource();
        ds.setDriverClassName("com.mysql.cj.jdbc.Driver");
        ds.setUrl("jdbc:mysql://localhost:3306/modules");
        ds.setUsername("root");
        ds.setPassword("Sinchuu@2003");
        return ds;
    }

    @Bean
    public LocalContainerEntityManagerFactoryBean entityManagerFactoryBean(){
        LocalContainerEntityManagerFactoryBean emf = new LocalContainerEntityManagerFactoryBean();
        emf.setDataSource(dataSource());
      //  emf.setJpaProperties(properties());
        emf.setPackagesToScan("com.xworkz.petapp.entity");
        emf.setJpaVendorAdapter(new HibernateJpaVendorAdapter());

        Properties props = new Properties();
        props.setProperty("hibernate.dialect","org.hibernate.dialect.MySQL8Dialect");
        props.setProperty("hibernate.hbm2ddl.auto", "update");
        props.setProperty("hibernate.show_sql", "true");
        emf.setJpaProperties(props);

        return emf;
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry){
        registry.addResourceHandler("/resource/**").addResourceLocations("/resource/");
    }

//    @Bean
//    public  Properties properties(){
//        Properties props = new Properties();
//        props.setProperty("hibernate.dialect","org.hibernate.dialect.MySQL8Dialect");
//        props.setProperty("hibernate.hbm2ddl.auto", "update");
//        props.setProperty("hibernate.show_sql", "true");
//        return props;
//    }

}
