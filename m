Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E3B6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkf07kV9
Received: by kanga.kvack.org (Postfix)
	id 75ED96B05BC; Thu, 17 Dec 2026 09:33:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70E626B05BE; Thu, 17 Dec 2026 09:33:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 624BA6B05C0; Thu, 17 Dec 2026 09:33:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 31D3A6B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:33:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2EBD01C3568
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:33:05 +0000 (UTC)
X-FDA: 85553717130.16.B2A2B09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id D71BF180014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:33:02 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xkf07kV9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797517983;
	b=2YYeLCrJFL5lXvXc2BWwWL3LNWK7mpjjISeS6b9sm2teD9RtDYWRdf42dhJXtA8IJ8+ppm
	02WqyiK/aBui9qH4K/fRA8sPmmiQeHrAqMkeaHsLgajQgq5ueBIT7YJ/FbhpZMYBwLAfqI
	W+gOK3mTYtgZHLSFdyRZRDcWj4Xn/XY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517983;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YDNmMtu2rJmPa49J4ArKnzBF/x1CAzdu5ljT1zZUxH8=;
	b=n5TEhz0zo+kM7GQZ/RoTU1MW1MTl9/1FwHJnPuVs+6dcLzQIGfd8Y3MbOcEu5OId46AIcD
	3fsD+4QhRHAT45B/nXu+pE6cDiRvtrpEjsN5Bk7VYLzliV137zYtNCBcmBI2WvYctbU33R
	I9VZ47mh7/FlHyzc132L/RZHKiZkGFM=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xkf07kV9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 332C04034E;
	Thu, 17 Dec 2026 14:33:02 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797517982;
	b=qwkGKH3EK61XIP33xNiojJTJ99eVlRNe64wDJNPWQXx3G503Ub6671H+/e/YneGhYcbe
	 xu3cHglF9/+vsFp7XCP4GSOHls9NpenrnZ4MuwF6gvYfqn1XuwL9ASRtSXg9+l4uOe4ML
	 ZoR3xnlEEZZQn3f5q3RRdzBhCCeB5Zt632oZnQAVcqMHytplLYklayf3QrQKCnyyNSSPk
	 WeLevMOky4SLnx6w2K9eoHi8e/D1qgqvQwKU+9AN7B1etu50fid74s5zyWMrwJhsXcazo
	 saeAC6YoYkU7rfHFFgupT9rjHM+7sPkY66MPoTWlYGsqmUhcMY4suVDByGaevDttIRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797517982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YDNmMtu2rJmPa49J4ArKnzBF/x1CAzdu5ljT1zZUxH8=;
	b=hIDbAEfAsR5JGzvmExYfH1k90EiaF2sRvJ+xzPPJHtjBJs8FQQjjZVM1j+Mttj3hGt2u
	 +7qdcdjwYOyzRhaGUO2BYJw9qBxD7BS0JsR5H76AHwdtND7bjkaHQ4ocVbMlgVccoKugs
	 tfZZ4fMWlSfc4KG06B8AsyOYjxWCN8N1+ZSexCVzOOz3ycgbfag9mC+aRZu4W6JHHD0Ke
	 o9y6UhJ5c2KDPUmEkEVc8GUcL6fozuHW2dByRfeongcoqzZeqMnWKnXE9WrM27+jXgcPx
	 +l5pu4bS14wOozSQXKqYw3JbaZqRjn2wAxsps+gS1zA+k2F3ocYTmO0IVouh3DKtfEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79D171F00936;
	Thu, 17 Dec 2026 14:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517982;
	bh=YDNmMtu2rJmPa49J4ArKnzBF/x1CAzdu5ljT1zZUxH8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xkf07kV9RcL/UOdgVnV+NhnsGHWdFALqui/IFq80Mu/q1SIsYEFzb11EBY4UQpx9u
	 Dj4FquY7casXmOcOEDvqQdpNaR2ZSCt3Qgzqpl/P7c7XY/wuhE+aW+IA8LNfEbW6gE
	 /8y5KcHMh+CENJnybn9dOHT6Q+d7duCi9hORtsOlIrJ00yaHn7PknGS/6PNuczxENu
	 VQzNwoiLAc52qJYoIBcu7nZiesZjF+0a8uQ9rF25f6yEAfyI+4tCVYBtRNFPxtnPTH
	 IB/wZ13zf0s/W+YtZVzAlXHiZ0SdBTZK1k6l/bnOdxPtSd2zE1NYPAdDZhPnLlvVXJ
	 P+IpunKmirHIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDDF554D36;
	Thu, 17 Dec 2026 14:33:00 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 22:32:28 +0800
Subject: [PATCH] mm/migrate_device: skip migration when dst is compound and
 src is not
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN2wrCMBBEf6XsswsmQlL8FfEhJmu7Qi4kqQil/
 95tfTzDnJkVGlWmBvdhhUpfbpyTgLoM4GeXJkIOwqCv2iitLBbX/Yxv/mGMGHmqrhMGMT2hz7H
 kJQXJWzx71gaj9U0ZM44gm6WSqOff4/nntrw+5PtxAtu2AwUpzKaRAAAA
X-Change-ID: 20261217-patch-fix-mm-migrate-device-compound-mismatch-77d622316688
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>, 
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797517980; l=3066;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=VoM9ScKaVvsFvnKEs2kfuFnK+9H7xt8zOK4AaqeULCc=;
 b=4dXAIraoYFTSfAbv5A/0nlAhh8HbgzC4hBWChlhxFgsyvklVKOty/QBK6mKi7Lmgtmz6BtBTp
 nrmHUWXMKtnDHmMWELj97KyUC5QErfqCAkotpz/mHMxcHzSITxwXDlc
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: h6ypm1uos7hr7q716dxabjum3mtkyu9f
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D71BF180014
X-HE-Tag: 1797517982-888117
X-HE-Meta: U2FsdGVkX19N7PSW4NthXPOlr5KNKShppSiGNTwnBAQdhSQltEhMyVyfg9/FAcRRl9wAmyWGZ2xy8ucMvjCIVpxOc9+5LxPa6I+GwESyQ8DLA+JWVneYJgIViD3xb+ex9LE17wnj1cmHoOLggg8/HLu0Ydt87yPsBQD52tWDncWUPDF7YwUNoqVDVJFXqb+0zWD2dI/Dvc4NwJo7aZ5DS/nstFwrWlTezjp0nTXMm0ZA+Wf3/vc53Y/uJy9KuD1WI7rfwfS097EWKZ2uOh/Vw4J/FN7ye3LZ0yqRJL0CGh7wFadHjjRsYi9NDkzQjOFdHwmAsZKWFrrK9Nhn3/BCkdh06WjETHa+pqMlLL+vUK8HzbrrLEEwEZJJ8o7bmcewJHZjUTF9tLNiV8unJXBPQVT50H9lzgPwMyAia3mEr+9S8ypMpflJaunmiD9e1OvST0mlSuMCT43kf56RuwsWC9uuJH+/NnSJyDXuwF1IzZ8HRX9CUmhjJAUPc0UwS5IV+j9OpRQ1jLvT/nmUwR9AqkrCM81JnWyYP9l1+OZbszR+s33ee630rZL8nQp7ytyxaKfVmL/tRDGoy1uf2qdVi4sLCDgRGN9DjYJtRbhyMJ0I5G1vkPsiQXowbXZubRmMeq8pj7tGXaxLibySSLxws6pqnS8vT6mnDhtVn5nO4JB7hQVjAcXyu3ccG8kCyN+Aq3dzmetSwEl3CloqajFgoMs/R6325Ie+Q0EEy+3Md+NS5xm4VrxX2i6yI98aN8LmJpWtIPUZwonyYXZhgUVnbVBa83zIlpNvQqrcPbBnMlZXuC2Rt9c/LnLbWTMaKvliOnlVFctzWuyWozj5rkc1fpQcFUQwq1XB39kans95CP+h+J4rjwDbbUt68fj6628xkOmW1Vn0LfclP7x2sYw1B5HupNpIiN+A7jCBBod6zs+FGTi8kSi1QkHjL5FGXd1fnQ8E5oS4e83/mkyuczU
 dJ2ov/t8
 MCPf8/B00ivXgzXN97qLbhCW/4qwxU131gSekD2jg0gVeu/YMJqU4PcsYiCxYeVSa3FoMoOjoNtZUZaLjgbddl8g3rg0WOdZ3dQL5SKyWoAySHZCuqePibBlZ+I3kC6lvJUyFI1CHFiQTFnwaVBHjc6QyGznxFvimuqOh/FPdLYzl4qME982zqzU5Fir6q1g/zAvROHuaQOlyPUB5eTenNQe9TLIVFSDS0jydSHcZy0xoxZottvO7Sqgln9KTyCxu3kPpTTTmIvfzbDBvZrgndHWm3PB1WMQKTwR7LDo01JFnoDpfJ+xqraLAZ1OyX9tPLA6MIf7MWiyUOdQ7B6uPwn1cwCcX7b6d7uNW6my8A7fay74SGY0fd+GACIzLyTqaPooM1wARzCIOajrokxTn2bKK28nZ2KbIua9hcRm1XnlSS9zyXZXVoHaUi8SZyhqq4v46bR3zHTdeXsTPQTlQ0+Ml8kedE3ODPXuEt708+HAumSGCqgYJZi8uAQ+AUoQSVmjc2sxYIhGwAZZaJr8/JOOTZtj13+zr63mdCppC7Hs74TcW9jDX7P+KMDcGkvAa3RaMUepMXu/GzLbhLqUIXG9PozAY0WwaXnusHoEmwFwithWJyJV0NwrL4OM3LBBn4AjK2AgQK9lr/l/bP4gLGIjlNz5cfRlgNok6EXed813LwskjthkR+liqcWMh95xnVDG/8qOCp1i+q1HGfHn97xHQZYTyEFoecoD8e1Krr7mvHG5l6IYzIbtd52SJ6EiMS+FoGfAOD5GfUhcODXZAQFaZzx3+yrjwdvX/yHgn2H0QIljNw5BdhGid05iOc9lfnCn3W97fgxKwwHzZMTCNzAn4HhfvGT4xq3Z/X2JZ0WGCjBYrEXbILdq2YkO8+V6Gl3Khz8YJiIZzQcPMEjWzxXWyDccRybKmY95u5OQV4u9e/0vWmbpObgIyxo/gotsiWBOqqOtkMthfDUFVxzQly7pIlKzh
 GrrkEMqg
 WfE+BLHRd+P90YqldyfRYG/hAIpVV/v35tFVMN6Uyg+RmQjlXAi7HH87sWI0/QKmb/fBEvyKtpc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

When __migrate_device_pages() sees a destination entry with
MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
jump to the next label.

Execution therefore falls through to folio_migrate_mapping() and
folio_migrate_flags() with an order-0 source folio and a compound
destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
mem_cgroup_migrate() triggers
VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).
Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
compound destination without accounting MTHP_STAT_NR_ANON and
mem_cgroup_migrate() moves the single-page charge onto the compound
destination while clearing the source folio's memcg_data. Because
MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
the destination folio (uncharging a full compound folio and decrementing
MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
cleared.

This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
caches order = folio_order(sfolio) before calling migrate_vma_setup().
If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
PMD after do_huge_pmd_device_private() drops the PMD lock,
migrate_vma_setup() splits the source folio and populates an order-0
src entry without MIGRATE_PFN_COMPOUND, while
nouveau_dmem_migrate_to_ram() still allocates a compound destination
folio and sets MIGRATE_PFN_COMPOUND on dst[0].

Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
is skipped (with nr already 1) and __migrate_device_finalize() cleanly
unlocks and puts the untouched destination folio while restoring the
source folio.

Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
This analysis and patch draft were prepared with the assistance of an AI
coding assistant.

Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
with scripts/checkpatch.pl --strict. A full kernel build and
runtime/GPU/HMM testing were not performed.
---
 mm/migrate_device.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..8b6396b666ec 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 				(dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
 				!(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
 				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				goto next;
 			}
 		}
 

---
base-commit: 273b0eaade4d9d8e93378f7397f45073de6f30c8
change-id: 20261217-patch-fix-mm-migrate-device-compound-mismatch-77d622316688

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>



