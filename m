Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEC01606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:16:33 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 4D8896B05BE; Mon, 14 Dec 2026 03:16:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A7AE6B05BF; Mon, 14 Dec 2026 03:16:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 396CF6B05C0; Mon, 14 Dec 2026 03:16:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 09AED6B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:16:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6469BA787C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:28 +0000 (UTC)
X-FDA: 85541881656.11.7B7D25F
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2C1D9100013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:24 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236186;
	b=MusOX/Zm2JfEDxb/ZqTg4YTXSndj7KQ4Ee+vL2nJBJOmfVGVLS4VLhNgs7b0mPsEP07liV
	5kTWHhOeSmRDF+dolr+ISEoDRb9Md1x2wpVGt2fQx/qV8gZRQfaPWEvspve1pCW/sUuCiV
	GuUs9N/9GDlV9oan29g6Ae8OxQQgxDA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=Wpdq8ra0SrvKwfE+fxl5p3UHgr2qa8HQiYlYhBXnyhM=;
	b=RpdBWdJN2z4aQimJv4U7rM6sJgAbVbzO9EvZu7w1qjCWqOEyuC8ibsPD62pTJQ0bvClH+m
	EAo3UJqBxKOlVwK5uIwX20wQ6vHoL+Fs6OlVywKxm/rzaDkC9+ZY2tH+yeZDkm2Qjt7N2x
	A9xQG/wfwJOf0TD8sHt0fciGJ5aO76o=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 9fef55f8f79611f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_C_CI
	GTI_FG_IT, GTI_RG_INFO, GTI_C_BU, AMN_T1, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:573bfbca-0260-4bd4-a194-568b43ee21bb,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:573bfbca-0260-4bd4-a194-568b43ee21bb,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:1c87ae86308c112564681856b37c9165,BulkI
	D:26121416161520BV97TL,BulkQuantity:0,SF:17|19|38|66|78|102|127|136|153|85
	0|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1,File:nil,RT
	:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9fef55f8f79611f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1967263073; Mon, 14 Dec 2026 16:16:12 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
Date: Mon, 14 Dec 2026 16:15:29 +0800
Message-Id: <20261214081531.501398-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2C1D9100013
X-Rspam-User:
X-Stat-Signature: xwme7rnwwug67bwi174cb3fnzz34fgme
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797236184-727091
X-HE-Meta: U2FsdGVkX1+H6hUZcd0a4VTeMe6YTsxchE0bmSDKLK8E5LZx3FynBWgvcWIjdk0OL0iKhvIgfwnjbdVvaWSBBvbD38kMQXzBOS9YdcGfBwtN6ii6WmJ4Di+jG8ba4WNQYuAiMlVpjN6IaykmOvQfkGxRpnD7XNsPa3dLCJeI9KkyGbeKbXai8qMHgmzpN9w2Ucjc7ypXyV47NVmSxoLBMb+0RzFJ4Lbc3wImywDXXfcrQaMSDXAKanD5QKDe2fzIErdgPz+V2gi+3uEc3LYTRbyN/jAFwfC4+E5rzT2ejTn4t8aihBp8ViTdoA/uSzfwzmF/WB/v9vT0ogq5QSKbs0BpXG6NDN/yvvy0KKIpYP1bSEh41uN5F+f6WEjpkJyvFpyqH/OHO8U6F+2TO1xoCgZcCDZlmW7Q4bfOcyPyikGt+NaNC0rfixQ/9cktMPdoROM3wT91xilk/S+jDw/TrWcENPToIfht55Sa0kI39TH3uNgPYXOnalLblcFAiXouw1yz3yFSqwQypDzzVXF/gA1T1Ke4RrB24uXnw1FAubopLF1LhAi/MgzvjaxsS0gBE+reF/0/zyvGCEp6FuI6n4vC7Y4pTr3MP1mclSOWyGWO2nsoOzgODfbIJhkOLbevqQU/dVIoEb6jLAIjZlsxrNTFGzhQV04Cx9145yK9m9eSs29BJbzFpo13bnfTeMTNMiIjTMCjqJN0Gg7i/CUgITbkpsV/0qIezMsqReck+Y55x5AaEgVxA+FqipNPAOHwD39wFskkNWw5QNSOvqNa8OxX+5fc1RsDAxe0WKy0qTN1jiCeRdk50IJs/Y1uiFsmUhTYe/XXkccc/VUG7cUYZ+P2VYXOnEqQDZW8knzmhri5S+rY0H1M827P+h+OI3hs2IIAEtY8c7pcqmr7jxQRK55DM4l0sGxwpoWiSDsKAI804bcBp3ItB4Rc7EJTvRBbUG6R5n2YfkvLQuEsZtU
 ZkLBBRTW
 Wc6ep8qE9S3k2VC77go97omuQxJC3Zd+iGxVNdifTY3FYUWPC2EDr70iI0xXFTuSGvVz7rdm96qVHBsUQWC59lgayPdURZuqj+TtVF7WCZwahiTs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The 32-bit overflow fix series [1] needs to be validated on a 32-bit
system.  While reviewing that series and preparing the DAMON selftests
for that run, I found the tests fail to start at all on 32-bit systems:
the size and age maximums are written to sysfs as 2**64 - 1, which
kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
exit.

Make the selftests work on 32-bit systems.  Patch 1 sets the default size
maximum to ULONG_MAX in _damon_sysfs.py; patch 2 reuses it for the age
maximum in three callers.

Tested on both 32-bit and 64-bit systems, and all selftests passed.

Thanks,
Enze

Changes in v2 [2]:
- Use ULONG_MAX, obtained via ctypes.c_ulong(-1).value, instead of deriving
  the value from the native pointer width, as suggested by SJ.
- Add Fixes tags to both patches, as SJ suggested.

[1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
[2] https://lore.kernel.org/all/20261212083126.596414-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/_damon_sysfs: support 32-bit systems for size range
  selftests/damon: support 32-bit systems for access pattern age

 tools/testing/selftests/damon/_damon_sysfs.py               | 4 +++-
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 4 files changed, 11 insertions(+), 5 deletions(-)


base-commit: 2a1bf643e45aca29e09262f0dcf2bad226ecc664
-- 
2.25.1


