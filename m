Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ED3D606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3AnKB0x
Received: by kanga.kvack.org (Postfix)
	id 76C3E6B05BE; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71DAC6B05BF; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 634316B05C0; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 41F956B05BE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C97A1A08DA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
X-FDA: 85489076526.14.DA674D3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 412F71A0014
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L3AnKB0x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978922;
	b=Lc9X9OTx88eYksrktrn2KeLPfCTdiUyLhgeWf3BGlEZvZsRTRomOUgVRRkdTzYOKNbgXyV
	19KZHwiiEAwADVzSRT5BrH6fOrUR7W5YAUi4tTaM7nfO0+63d/j/0QthgXcDdNuUOrdl3o
	U1OjkpTqG2TFbq7hD0iPnGBpDSd2T50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=wCsZzsFPCDDZQIDiVW27TFW54q1SWfe09wNvy2J+juA=;
	b=z7j7dYjYuc+6bSMtlMoJKHLnGvCK1Cdxcgo1QxykZ+Stirgrxx4gBpGFeZVi6asRsGA6bN
	fBgK7MNNbr/wF5R258iTDFjV6QXLEPRyG9OV8GoJBsngtfi44gJrZzeM0uOgNB+mRHQsUQ
	aaoZUdjh28YJHrqVSNLI7Qr178tEVfY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L3AnKB0x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5A0661870;
	Sun, 29 Nov 2026 19:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116B51F000C1;
	Sun, 29 Nov 2026 19:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978921;
	bh=wCsZzsFPCDDZQIDiVW27TFW54q1SWfe09wNvy2J+juA=;
	h=From:To:Cc:Subject:Date;
	b=L3AnKB0xuymq0GRIp1Qs6ZmGIVnppvoQECJ6IM0TUFZQlqPZglvrlz4agLOelOTq1
	 58SO6WiBfr5Sk9+nRbJP+iryFdvEpVGPQxcZWot3aanSxjorukokZQeKeIqtaRKg3+
	 Otko69BNyKAvY9yNeTLyAYEsQgzyzMUvozEsaikj9Ti9zqbcviSBTk4mk+wpYdGDNy
	 Y8Zw997CcDbTexPdp06g3zOVlmt0yJe8C684xv0RzwSzvp2WaEjAvX0hJGWQ2e3ggB
	 4hIj+ZUM5ew+aKnuyRRX08n81ZJ8QlSBHx+zusQK1p2/d0DX02o5sp/PO8Dj8dzGGA
	 VeqzpKgNDTFAw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 0/4] mm/damon/sysfs: refactor state input matching
Date: Sun, 29 Nov 2026 11:01:47 -0800
Message-ID: <20261129190152.89889-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 412F71A0014
X-Stat-Signature: uf3ra1jmnj1t3nce8m3h4hd99azu14bu
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795978922-595629
X-HE-Meta: U2FsdGVkX1+oqCr6NPEmw2NSONjVC4PD1fxk17mll+dyeKxREZCV27hCGT9Ngydhp2Sgwf/hn8Iq8V6qJiliAH+ngldd+T233GVKAHNU68x9vWwgOJZ+aIlqifE9z5GigrIvPO1O3TLBC2CE+KZ/A1Zq6FDh7k9TED2vdOo3XGpuenzw7bYx5zOLJeudt0h8AbDQj6EhatyqCgZGCyfwl+GOlK1MYFh9pRhLMDi573iCtcDL2QAAW4ZlA8r3GAmTshieH8zYCU4JxubneFHwEvq7G2lopiio9WGvLdPRpm6bG1eJo/ZOB0NZlDmpKIZeup4DflCGOKzKdMdWRB+c48dQF20sR5ADttuYSqCxjNrr1JXg0odtnS++NGMSfiBjBNoKdi6bdNlUPtfywUC9XG2hccXw0MYFGnowUJEj+9O2NcrjuCgKse5xluwviKzHIThQDOpWtIst/7SGRUghE1q43OEEo5CDSnn0YBNEtfVy7+1PL/Ki2UGHCAEUdfsrw+c4gVZWRHq+zS/BCr2XWgZio38tz9Y7oWtteaGJdbNC+IQx/dEmLLG8LGU6/E69CAAkjY214cLzS+CRsqjbWfyzowMlcsFpzj0CdzIKy60U5HkKzOXe3iWJh5Ej1VtEVzPrjQZDSuBy0qfDfOG/wTu+UiMsYC9oPVlMNyjlDV4LayDDx7bzDq92VrzpP098ew0LoSYGcnWwQFzlJpOAztKIwOXotIRqBf4HoVAJg7THixqENb6Q5/2mB6vb1TtkEsV+6g7/U+e/EVtmnWkIDfgu1Jq/Ir54In6lE4qM43n7JGLdCtSNYh/+OapkjZwkv9DlLax550GZoMa+4RSYt1nb1D8zvx/jIsKmgBblFuploNjIvD5YT7lKbak+VAzvoqDymSXFiYrPh5Jey2rWZwTV/jpx/8mXinH0UYnV7APcbcqyXaIDXNJTyS4ug5kr6faquBQbdvDqWMd15ZM
 OnWGzXhH
 hC2j7SrwHkcBmeM/MQyRhD621kRaqZKBxT3kuFgTsKoylOSIdM2hG953tsJwDX81GUPpuAzudPDGGVrNaFq/w4rItXv1/Iofhii2WC6+qTudf23AfnOCDOn00AHhFsFJwMGRzPoJPQW4CSeOFvkrlY8McpCNJRnJEOTVAg0QCWG4RLy9VOCmamcpbgd/Sb2NqVky+PqnSIb+1Ea/awKxNQHMXI9t0mW0kMTg/K2ypQfA0kwnRWDf+OqIXMKGjaPpAyJdW/IoTFI5zDbztiDO1yL0ub6mu7HuI2MuSL/DoNLdAR3g/fdSoZuaxlTsmWhfxIbdM9xJze+47a+8qrUDsHG0p+j32xT5Gq5hdozA5G5rtB9RrMg7NSOSHEINeAkgtZpeEtz0YlJ06UkPYCH0ejxYX4itLh9fToCxTgRH5f6E21KQ1ZGTYEjKcR9vz/1Xus2PO8upulXq9Bnw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON sysfs interface uses an array of strings, damon_sysfs_cmd_strs,
for kdamond state file input matching.  The array has expected input
strings in an order that matches that of enum damon_sysfs_cmd.

It is easy to mistakenly make the order broken.  Other file input
handling functions use dedicated structs for such matching.  Use the
pattern for kdamond state file.

Define a dedicated struct for the matching, and an array of the structs
for the existing inputs, via patch 1.  Change kdamond state file write
and read handling functions to use the array of the new struct, via
patches 2 and 3.  Finally, remove the input string array,
damon_sysfs_cmd_strs, which is no more being used, via patch 4.

Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261128222959.585723-1-sj@kernel.org
- Fixup commit messages.
- Collect R-b: from Enze Li
- Rebase to latest mm-new.
- Drop RFC tag.
Changes from RFC
- RFC: https://lore.kernel.org/20261126210619.97634-1-sj@kernel.org
- Collect R-b: from Lian Wang.
- Remove unused NR_DAMON_SYSFS_CMDS.
- Rebase to the latest mm-new.

SJ Park (4):
  mm/damon/sysfs: define damon_sysfs_cmd_name type and array
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
  mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS

 mm/damon/sysfs.c | 87 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 64 insertions(+), 23 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3

