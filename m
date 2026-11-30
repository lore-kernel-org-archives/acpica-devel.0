Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058492;
	b=Bxly4/5zRj5GaJi37L+VSrdZjwwGn668PYvG7OlsU8ANQcTYqtPg60pZ2VyZFJldOIfD
	 Ohiq8vcBev+PXSWcqaGiG6ieWj1zEk4xihiZkD4SG7u68J9++Mk0mRZixNx25vENadg0a
	 UjNRsUfhsSclx7bjOU3ZJXNXBuc9rpiK0D3PoBdOl5lffo+mzc6oAhKN9If/HlIlEGYPZ
	 RJynlt6DnqvC/428+NwaRrVuertRvQjocCq7JSDeeFsO2ZZCJQuEBbjMyrdlyMrl1tphR
	 P8Rltvj0Xafz1pPVRg0TGN1xTbSqrBbUicEtLZC3KKqVwj8k7LrUe0Gq8HQIfTGcUJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058492;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B/b1tm1yDpixpsRHWvVKF4aOmHNSjC67/DSEi/AsDFg=;
	b=XPnPxnEvSglt/ui2fk+QvscR9GvYTt2shH99vvuTakj2eY52MKLzJBt7MRwG3p8lQleI
	 Z5pcT7NJ9oQLnbz49exWKSyFWSyXVjosZ8BQFz8sI62Tu3OwYpCdDv06U5CoW0ZiWP1Ev
	 GNjRLZwIbF0JEHmQiU4CKS5B7ejJkkWOnFVSKVK5JICLaV6wQdFarzx3oAq6hOiZK0LdS
	 SH7PU5uWIEPpepTUx54goa6kZLVcz1MrI7diyREEqTpaaqclP8K7mz4jOE4WJJAto7c4U
	 z1h7U0Tpu5QL3Yib95QVIQt4Urx3krsw5V/sxwpneHqriCRDBjXlL6oTAYBvjnouGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cQII0wvM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98FD4606A325
	for <acpica-devel@lists.linux.dev>; Mon, 30 Nov 2026 17:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FD4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cQII0wvM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F00D1595;
	Mon, 30 Nov 2026 09:08:08 -0800 (PST)
Received: from e135073.nice.arm.com (e135073.arm.com [10.34.84.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5195A3F86F;
	Mon, 30 Nov 2026 09:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796058490; bh=TGFenk5phXxVCOR/TE+EjPAT0T6kLtRgI4rYAtKHNFU=;
	h=From:To:Cc:Subject:Date:From;
	b=cQII0wvMSVQBIjKblhd8MBChc5ayPHcX3nODROYDvqNFyB0T3YJo3O15YrLQu36fL
	 7ukFi7a4aWLSsA/jTiS2usaGn2OtDhORSGOllhfj1+spWKDeGka3kk/1TO6isYs+57
	 bohXlRfiAmh3Xc/7DcOmliyyMv/3V7Urh1nCLnKc=
From: Pierre Gondois <pierre.gondois@arm.com>
To: linux-kernel@vger.kernel.org
Cc: Ashok Raj <ashok.raj@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Pierre Gondois <pierre.gondois@arm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	"Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
	Terry Bowman <terry.bowman@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Morduan Zang <zhangdandan@uniontech.com>,
	Breno Leitao <leitao@debian.org>,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	acpica-devel@lists.linux.dev
Subject: [PATCH v5 00/13] CPER: Add Memory Error Section 2 support
Date: Mon, 30 Nov 2026 18:03:09 +0100
Message-ID: <20261130170438.323355-1-pierre.gondois@arm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CPER Memory Error Section allows to report memory related
hardware errors. To support:
- up to 64GiB DIMMs
- DDR4 (bank group and address) and stacked 3DS technology (Chip ID)
the record was introduced a short-term solution:
- Validation Bit18 "Extended Row Bit 16 and 17 Valid"
- an "Extend" field at offset 73.
and a long term solution: a new CPER Memory Error Section 2 record.
The new CPER record was introduced in UEFI 2.5 spec release
(February, 2015).

This patchset aims to add support for this record for existing/future
platforms that might/will use it.


The support is mostly duplicated from Memory Error Section handling.
Other than differences coming from the content of  Memory Error
Section 1 and 2, differences in the support are:

- v2 do not rely on a compact "struct cper_mem_err_compact" struct.
This structure was used to support older versions of the Memory
Error Section (1). This is not needed for the new structure.

- The compact version is also used by the tracing framework.
To avoid relying and propagating a non-standard record format,
through trace event (cf. extlog_mem event) the new trace event
prints each field individually.

The last patch of the serie was only build-tested due to the
absence of relevant hardware. apei_mce_report_mem_error() and
arch_apei_report_mem_error() implementations were also removed since
last version.

It will also require a proper handling from the rasdaemon. Applying
this last patch without rasdaemon support will silent the reports of
Memory Error Section 2 error, cf. ras_userspace_consumers() check.

Future:
- _OSC support (if agreed)
- Addition of arm64 tracepoints
https://lore.kernel.org/lkml/20261023170405.000060b8@oss.qualcomm.com/
- Emission of lossy CPER Mem error v1 tracepoints for legacy userspace
  tools
https://lore.kernel.org/lkml/at0rs4parlHFGI7k@hu-ashoraj-lv.qualcomm.com/


RFC: https://lore.kernel.org/all/20260929074659.2587216-1-pierre.gondois@arm.com/#t
V1:  https://lore.kernel.org/all/20261019145643.1877246-1-pierre.gondois@arm.com/
- Corrections from Jonathan's review
- New patch:
    [PATCH v2 4/6] EDAC/ghes: Extract error report initialization
- Last patch not in RFC as it has been reviewed by Jonathan@
    [PATCH v2 6/6] ACPI: extlog: add Memory Error Section 2 trace event
V2:
- Updated ghes_edac_init_error() to ghes_edac_init_error_desc(),
  which now only acts on the input "struct edac_raw_error_desc"
  + added lockdep_assert_held() to ghes_edac_init_error_desc()
- Accumulate failures with "queued |=" in ghes_do_proc()
- New PATCH:
  [PATCH v3 5/7] ACPI: APEI: Extract common memory failure handling

V3:
- Added <linux/bits.h> include
- Used pr_warn_rate_limited()
- Removed one warn for smbios handle overflow
- Replaced __string() -> __string_len() in trace event

Added patch to us scnprintf():
- cper: Return actual bytes written by DIMM location helpers
Added patches to increase buffer size and prevent overflows:
- EDAC/ghes: Small buffer fixes for mem other_detail helpers
- efi/cper: Pass buffer length to memory location helpers
- efi/cper: Pass buffer length to DIMM location helpers

V4:
- Re-order patches + split patches following the suggestion at:
https://lore-kernel.gnuweeb.org/linux-edac/20261124151417.GB2156781%40yaz-khff2.amd.com/
- Update of the commit message following the new split.
- No code changes once the serie is applied.

Pierre Gondois (13):
  efi/cper: Prevent buffer overflows in cper_dimm_err_location()
  efi/cper: Prevent buffer overflows in cper_mem_err_location()
  EDAC/ghes: Rationalize buffer usage in for mem other_detail helper
  efi/cper: Use BIT_ULL() for processor and memory validation bits
  EDAC/ghes: Extract error report initialization
  ACPI: APEI: Extract common memory failure handling
  efi/cper: Add Memory Error Section 2 structures
  efi/cper: Increase memory error record buffer size
  efi/cper: Add helpers to handle Memory Error Section 2
  ACPI: APEI: Handle Memory Error Section 2 records in GHES
  EDAC/ghes: Increase memory error location and detail buffers
  EDAC/ghes: Handle Memory Error Section 2 records
  ACPI: extlog: Add Memory Error Section 2 trace event

 drivers/acpi/acpi_extlog.c  |   6 +
 drivers/acpi/apei/ghes.c    |  58 ++++++++--
 drivers/edac/ghes_edac.c    | 211 ++++++++++++++++++++++++++++--------
 drivers/firmware/efi/cper.c | 137 ++++++++++++++++++++---
 drivers/ras/ras.c           |   1 +
 include/acpi/ghes.h         |   2 +
 include/linux/cper.h        | 138 ++++++++++++++++-------
 include/linux/edac.h        |   2 +-
 include/ras/ras_event.h     | 102 +++++++++++++++++
 9 files changed, 548 insertions(+), 109 deletions(-)

--
2.43.0
