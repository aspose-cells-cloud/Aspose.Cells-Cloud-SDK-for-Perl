# Aspose.Cells Cloud Perl SDK examples

These examples mirror the Python/Ruby SDK examples and target the new-model
v4.0 API. They run from a checkout of `sdks/perl_sdk` and use the hand-written
facades or generated request classes.

The examples live in the repository, not in the published Perl distribution.

## Prerequisites

- Perl 5.16+
- The SDK dependencies installed by the normal Perl test setup
- Aspose.Cells Cloud credentials

```bash
export CellsCloudClientId=your-client-id
export CellsCloudClientSecret=your-client-secret
# Optional; defaults to https://api.aspose.cloud
export CellsCloudApiBaseUrl=https://api.aspose.cloud
```

PowerShell:

```powershell
$env:CellsCloudClientId = "your-client-id"
$env:CellsCloudClientSecret = "your-client-secret"
```

`ProductClientId` / `ProductClientSecret` are accepted as aliases.

## Running

From this directory:

```bash
perl Example_QuickStart.pl
perl Example_ConvertWorkbook.pl
perl Example_StorageManagement.pl
perl Example_WorksheetManagement.pl
perl Example_MergeWorkbooks.pl
perl Example_SplitWorkbook.pl
perl Example_TextProcessing.pl
perl Example_Protection.pl
perl Example_GetWorksheetCell.pl
perl Example_CalculateFormula.pl
```

`common.pm` adds `../lib` to `@INC`, so the examples work without installing
the distribution. Outputs are written to `examples/output/` (git-ignored);
cloud examples use the `PerlSDKExamples` folder.

## Sample map

| Example | What it shows |
| --- | --- |
| `Example_QuickStart.pl` | `Converter::convert` local xlsx -> PDF |
| `Example_ConvertWorkbook.pl` | Local PDF/CSV, cloud workbook and worksheet export |
| `Example_StorageManagement.pl` | Upload, list, download, delete storage files |
| `Example_WorksheetManagement.pl` | Create/add/rename/list worksheets |
| `Example_MergeWorkbooks.pl` | Local merge; `PostWorkbooksMergeRequest` |
| `Example_SplitWorkbook.pl` | Local split zip; `split_remote_spreadsheet` |
| `Example_TextProcessing.pl` | Local and cloud text replacement |
| `Example_Protection.pl` | `PostProtectWorkbookRequest` / `DeleteUnProtectWorkbookRequest` |
| `Example_GetWorksheetCell.pl` | `GetWorksheetCellRequest` |
| `Example_CalculateFormula.pl` | `PostWorkbookCalculateFormulaRequest` |

## Notes

- Facades: `AsposeCellsCloud::Converter`, `DataProcessing`, `Editor`,
  `Searcher`, `Reporting`.
- Inputs/outputs use native paths, scalar refs (`\$bytes`), or
  `AsposeCellsCloud::FilePathSource` / `FilePathSink` / `BytesSource` /
  `BytesSink`.
- Generated requests live in `AsposeCellsCloud::Request`.
- `common.pm` provides `client_from_env`, `upload_file`, `download_file`,
  `ensure_folder`, and `do_request`.
