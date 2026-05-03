
package database

import (
	"gorm.io/gorm"
)

type DBService struct {
	DB *gorm.DB
}
