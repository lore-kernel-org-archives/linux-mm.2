Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92889606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE3MhPI7
Received: by kanga.kvack.org (Postfix)
	id A2FEF6B05B1; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E13A6B05B2; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F70D6B05B3; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6ED0F6B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DCE0D12078B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:08 +0000 (UTC)
X-FDA: 85485972096.02.B445AC3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5E41520007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eE3MhPI7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905007;
	b=JMut9uvSh/an0BTEGHKUs69c2nZbWVWVPZDUycW4FJpH7puWaTajZoWUMmQcxAYPOAO4v5
	YIfWuakZVXj3OL3G7872oaN9pqIagumTxkc+i9Elry3ms5/nYPET7Mnle9YLfmeJHfSgJb
	2kHnp1CgfmtawOWT8X7VbUCPYHVsv6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Ut91c4Hd++uH0CV7jYk9Nm8V2spWIrI57ZNqX4xdaf8=;
	b=xOhkc6HHzsl+fCrDPjsCgl3B3y5gvcyRbKIQnLszipVFSSzkgh/vwQOdKWerKH3igK0yZq
	opwuZCPLiS31KSuiNoxA/5KJylxtfszpWA5nh+cn7IaRjEtqVo23tjSnSNhM8pWJ3Gft/p
	TI5jjhumS+KsLa+cqPdUaW2ol0qYu6U=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eE3MhPI7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E71786092B;
	Sat, 28 Nov 2026 22:30:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB031F000C1;
	Sat, 28 Nov 2026 22:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905006;
	bh=Ut91c4Hd++uH0CV7jYk9Nm8V2spWIrI57ZNqX4xdaf8=;
	h=From:To:Cc:Subject:Date;
	b=eE3MhPI7WZ7XlzuGuOiO76T617KYrXBDnKwNjmIB3oVOaS+JeYk63m6Un9KAHnyny
	 76/2vM0t+3CEYkxXM7YmHhjcn5jFqje1BHUCUE2PWoSKgzsyO2fwF949o3Ba9gBMpK
	 oDYFsz7DbUz/UDE+vugAWs5vlFFu50q0BbAJi/Z3lAwytudRFhnKUZP9raDSrLZncj
	 kIfL3slWnvRA/SBicoG/HcbmO5vReJFrytpe1oKwVaMdMyQJHtE7nL95Yjqvyg7O68
	 1jRP66OPHgI+SBtpmxjkhslQRSrq2MZjpw+g4CtLcv4Etpk2izLw43oMoi9I4RNCDV
	 JDoAEQ+mV83pA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 0/4] mm/damon/sysfs: refactor state input matching
Date: Sat, 28 Nov 2026 14:29:54 -0800
Message-ID: <20261128222959.585723-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5E41520007
X-Stat-Signature: f5196qttcpa4dga61sebnmmth6ph1fgb
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795905007-426013
X-HE-Meta: U2FsdGVkX1+rbo/cApPGikwOy21Iy/lT2wpkBvpmRoQBxvCPPrrxyZk3vkYI2uaXgvg/AgvTM+6hiJLTAQm6nl/CEv3YkdPtG/glLcgGt0prIf/VSUO4D2Zvx/HE5d1xiZDwTfKMXehFcid9fQ2M5+q8hI/YXJa6TRh84T5gcKPMut/8tidL+UXbZ5A0FxcKITKVVvy19D1EFPXLFooGLK4UlLtX+0S4XfqvMnJEaQjU2+hzHJ4uZIOOmAdR3cYPKz3VpmomzzlnQdtdISlW5feWS02HBuoMVownXWush81ms/M+ubo7TkkPsACpN2cmO4lK3jEe0rF1zSsp3GQGbjORi+wldViw5GTD5DO0AL4Niw2R6aqInG1Z4gxrfDACX3BvOikUWjdvWucYnseydPGqiWgpZ2BFmX5xlJ/Z3w6XhfiBUlH0gbgsnYfPp47tkGZvNmMbO1MV+FbAd1sbGPDFxxYuQXR+tnENxxXAMNjj3eV4UyLjzAgWJIoTthzPfoh0gsmP7l24TeyEMpTxJApTaKRTGnO5cJHpJ+1Le7sMM2vmp+XlTNEpjQgsY7KTuJcLFV6Eik84uF+HvrLII/+gscZYuII4uJEw2sY87HFjbSfgj4dNEGYqBWOmnz8lUpU36NB1kYCxOTSUQYFEpeHPqg0U8MLWvPxaF3rycvvUCKsrYwWJLMVhiewP1Ty4itMsGjsQC6id30h3ml/Ci8vDx0Ck7sfZOfwDebvhijJHKLD3cRGEx9zuYDODp/T3B7pDdxwKNoE0fsRB1iKnzfG8KAblZ9O0eaMc7sHdya4PPks2Z9Cy9uGaGfLc6zHY89butmMv2CcSkc91HgYmP+UzGGO9YCQ7FnFFvkSJWHFLZsVhUnqwY9ZXlaMruwpPuiwa+QhMcMvZpa3gTpJn+1GD5OKyHxJt5lkKHrnpHrM7oM9faKDMlCsQKQ07pAEhwX6kJQMmfMTdWf18Ih0
 CBhIRjql
 1wmmGyKnBwhiyf21DD/6KSK+XH+IZUeTYxojiNwr81UQqcTZgZdqPoPg/wsnMETM8GsdUebruSFvd4hmxu8433A70U5Pp22U1rCwPsA2ZoVA+RMZ/YU1pctDQmRaESpVuikWRdkfn8lIvrzoF++5KzavpwkOuQOnj7Qxl6FcwmvbTi5ykotHLLT6KLrWeqVj7Gb3c4lKgH3ziRf8z194qy2X+BItPDTP3vpWdQA1Lb54DUyw9sd5wuuizi3AcwsdS736PrnUNHA3Xd3p0mreh7YaYPbeJQH08DBRzTQl5Ux7EpMHfjmoaQd+2YyadUr3VHd/0/+EnAUIhPKj5Ex0P6FeE6x9J8Fauy/SjY6HDyx6sXCipE7qni8utmltRYOPaRGO7Vxpx60g5bsDJdqePtMPVYaAJvNI2JdrTJ5bFq6qZK4Dyvw5/juQFrAwu5ySvb+suwC0BP/ZbRcY=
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

Changes from RFC
- RFC: https://lore.kernel.org/20261126210619.97634-1-sj@kernel.org
- Collect R-b: from Lian.
- Remove unused NR_DAMON_SYSFS_CMDS.
- Rebase to the latest mm-new.

SJ Park (4):
  mm/damon/sysfs: define damon_sysfs_cmd_name type and array
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
  mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
  mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS

 mm/damon/sysfs.c | 87 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 64 insertions(+), 23 deletions(-)


base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.47.3

