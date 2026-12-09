function imagesFolder = selectimagefolder(database)


switch database
    case 'DDSM'
        imagesFolder ='IRMA_PATCH_database\DDSM';
    case 'MIAS'
        imagesFolder = 'IRMA_PATCH_database\MIAS';
   
end

