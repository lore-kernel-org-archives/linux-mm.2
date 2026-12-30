Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E61C606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 03:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUaBV6aA
Received: by kanga.kvack.org (Postfix)
	id 5B2DE6B05B2; Tue, 29 Dec 2026 22:15:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 562B96B05B3; Tue, 29 Dec 2026 22:15:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 451BA6B05B4; Tue, 29 Dec 2026 22:15:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1AB606B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:15:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7441D140AA1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:15:19 +0000 (UTC)
X-FDA: 85599183558.15.F3526F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 387E420010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:15:17 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EUaBV6aA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798600517;
	b=6jUUEG+9qJr+hqyJOkX9facGgTOrqqau09Z7mOUsR2e7y4+94TxJCjiI0FsPuQso/QQLNs
	rTy1X4UMZJAA2jNykPFaKxXavFig+OSOFj7iU7c2zKSxGwK6H05zO6VJQ4znjgY/sUoEvf
	z4VyAPkQbatse7TUzh061o3Lbifmlf0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798600517;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=zxt0X2FusEaianUustVqkz4R5MCoJpDqGcdgYdgFJus=;
	b=WolgLuvlJ14CuuHtjWWpmPkVCfIc8sc8DfWIe9HBHcKCnr8GzlRApzT9pJuTEwvcXfL9pN
	6sRP0Agfc6iP+w/wlzYk1hVUiKWYJGcHcY9C7YKbzCCoC4Tc7QjhLoghLPYdKbHtvI4UGp
	ockx0dBB9ETjn1mpAM6pdgnBDzvVyEI=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EUaBV6aA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B7BC406EA;
	Wed, 30 Dec 2026 03:15:16 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798600516;
	b=vzmhxfIePGpORVo5lIwrnOd41spHuPAXKUqWW4X6DNKOfMLfSM31lDcWmpiFQD47WGbD
	 B+/N/YSACIkc8UnE3Q2zTziisV6UfijsYV4LFw79YL0z6nc2UlQBkbFJOagsx+j9cSDRl
	 /9uPYJoRbT7NhyW1DKWXWDxvlzHxfCTm8eXa842lYsI3XzMmoSJFQSYkF17j7BVUh/6We
	 uj455tXZWiWoLoErU6er6vPgOmaCDdqh733ibFVa9dTZKRaoTcYjs2Ak/gJjKry8Ti3Xu
	 VdQf9I7dHp+5J8s22uG0rlg4FiPzAyAAOxqu+RPaQYhULYBEHQK/4p/WdJ2C3P/89DQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798600516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=zxt0X2FusEaianUustVqkz4R5MCoJpDqGcdgYdgFJus=;
	b=Efo0SgtXv6jLEbPRHFrgf9VdFZUVII/JEt1Q9gh6FfTKnAsfgkhGq7QlmY7659nCV8yU
	 Ka+4YZ714YlOVcjsKnNe6wVH7QvYpf1Qg5hwvLKQqe6dOOHWD0+jkPTgeJO9XG8pBeDOu
	 QbXjofOADRjtoFMq+J6lfHRd2SQDCh+XswiQPxwKQMo0aqGw2yJDhQR8vcnqwy5fYEKOf
	 cM2u4wmb70ELO0bV2PJL9XiHF+45W2rpVDDbgLNpJa5sH8z/8y06W2VKNrWmGVDUlFOtu
	 HOTREHrxSlJAiKe4AcApBL1pP3qI1Tr0auT5cOVp7f2JwS2d1qLs98pTYJBOpE6N8jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64D1E1F000DA;
	Wed, 30 Dec 2026 03:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798600515;
	bh=zxt0X2FusEaianUustVqkz4R5MCoJpDqGcdgYdgFJus=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EUaBV6aAgO0DgX9XCwXH/93gTPe+4GD7gCy7hzOoBFAT7wSZbSWPksSXHkBg9EAR9
	 TMI17AJ+HMgdc1lKf+6HKEn23/rxsnMLdji5HHelZhr8WqNpxPEX7oVW3gSo1mbR1T
	 KDlj2Fk5CW9dyDo7nE+hCb7CDDesgFb/3qbjAN3MQeOMHNeKMn/OI080cginjFATnm
	 c/oAnwQAFuszK7xtjHif2swaFoS8eXEJju9/e/NuU2dBY8dxTeY3D/8QUyfbpVdDzk
	 +ugcx4BF+7GJlS/NDPQXT16GkZ9YEnz3IAvzCOSO9WljenorXMw/eXQqD9g8KwiVpQ
	 fjky9YaiVix0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B48755898F;
	Wed, 30 Dec 2026 03:15:14 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 30 Dec 2026 12:15:15 +0900
Subject: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
X-B4-Tracking: v=1; b=H4sIAEJ3NGsC/32NTQ6CMBBGr0Jm7Zj+ICSuvAdhUesAjaElHa0o6
 d2tHMDle8n3vg2YoiOGc7VBpOTYBV9AHSqwk/EjobsVBiVUI5XS+OGXWXA2K0ayE9k7tkMtr1I
 qrRsLZbdEGty6N7u+8OT4EeJ7v0jyZ//VkkSBtRaaqBa6PTUXNjM//Xi0YYY+5/wF5JZ10bQAA
 AA=
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
 Hao Jia <jiahao.kernel@gmail.com>, 
 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, 
 Cai Xinchen <caixinchen1@huawei.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798600514; l=5184;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=77c/krHBZmkylKzBxIAlhnQXFy/vIVvp/YmQDW1d2Bk=;
 b=tQquB6zWu1MRSAu0H9TRa17uQzARZIUE0nBewSfQMaCKoV8MHdufY5ImaTK/JFP4vEwX5yDh2
 nDmwSAq/7kDBopEGNbCQQH4pT1SljpgJclM91kPcpMPmFLz4ueLNYGI
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 77161ixqcwhb1qzztsmenfw8u9o18wxc
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 387E420010
X-HE-Tag: 1798600517-260596
X-HE-Meta: U2FsdGVkX18uk4qKmoz/W6cbjKvik7mmkMbTIUH+rNG/onE1y1jK2l+6zTvYNVudgrk/WWCZWjyomQ0vHjjxKu9GXX+XZM+1hgqNXUjeb6StDlpljEhrhLdilzFR36Rc3c6DWvGPMRWqeAwVLdDVMJrfsn6rl5F9PWo4/9InlbmGDP13TP69eErirs5JGiS3HMiNeTxN7gWqXMGTfjai2wtz/4PnwG7HcBvpmknCU5JcySHYx+UbXq3X7jpcZsN6297fffPkMnviliMt6u2m1ib5U8/Xff9Tt2nCAr0XGbcINjTNq920sHIubUy5jF0xC0lOnEBHYpRfI4Y+PKTKqMb2hOowP1TvtS6k0LZcUyEfhLldawAidJdk5Zh/h02VRthCQpwIGpxofp28x+d6IcXicKEmW/sFc14Wscbld/taDpujF1mY56g7j89/AGLr2pGuenlotUcGiy8Js99WWCaOyKwjZDvt/CIpCNvBMxSxTHwq+tepMmZhXePGvX/gDH04ELPnGya2R794ZGPCwNeerUPtvGQumlrQyr+HLxhZh1ZQPWPLNAcE9DM8yiWXTJGA2SXmbyoN0Scwq7YDjsh+VE+1mMRxyFG3gSWfefYjBuoHM8Kd271aj9Y7IoE+JT2NGnT/ih7eiTlp44QXChh1SkUlZVU988a/+LDpzftluOe3As5gbpNfJzl+fk1isPazVkwy6zABG035Hl/50ewpicXk1I2yu/1U9kl03F5tjpuQ2r5/FLzvEVsELP8/aOXBnekUCvJZwX565WtaX15tZqf9QQtG6jOKsmEqWvrA2/JxcSJzAAoOXZRQ9p8NnSK6xvd4Uu3//63bHrAs6ZyuFP4HvayOwl7XjxoYQ16Y7czLX1Yce3/9hljjJwZv3GrnMQguKJb4rxDKPf1OYFB09vCagiJtv/DtjNN1kL7MkSR0WGFoOHvVT3eHwOmhI/+r0D/jazxQw8tw7Py
 S6MiNELa
 W6AodTHJk2IpCGgbzwfY+7dDTmiQztRKP8BcCcOQtt+kd1F+YGdAjoISV1xu//1206IEYLqTAfeaWSOdHSVkW14unjWN/IUWqBD0LTHWXLpV8VDY2vhDPTLIch2ej5Otpsbi+VCIrObwxdi8WUlONebXlNtCst2fvdq9s2FGZB4l/88ZNtK+0+ZBUw83T4bgGiXO//jnR5TH98Z6WplptaNNlU5a44RqA/n2PyBwS5Q1c5yXOkF6bnYEPybbt9WpmRAQSgY9SOm2xDEemDyOLtX/L6aigXUc4Ztkzk6CSezYmPsjTp1ZbnK3YXpLTeS1wLy8v1g52R+zvnBK7WbgEargeFkYPYvSqSYElwFep7W4Tu710g54938RYE/IuPlPpBGZqLQ6/4uBfn3kxNc4FsCqsePoRBfYXL8+8LMfswynOsbjtCNqFAUyQNjDtIB/pRLYD8+rqIdbAdeB/mQNvJG5xe5fnfVdbXm/UQH6tFOXObSWi/XO5VaYwpc0fl/X1nUFD2cSYIqbDYrOibJ/OgooIAeEYM9SWJlQ4D4BQcT+HesStWVW0oXgC4F9Uh9xDJXXwPWrHkplSurDMpF/H8p8r5xz/MDsyJcmd79vFe3A7dB4OW4MBhgVU1L7+e4omO5NSZlo34vxnFRmlnDqiszHAWE/qHZ/s30I0jN0b7wUO+cRuzz7QIRXoProCh5MngwrVrW/i/a+2XLrpenDIt7GyNHlbs5vXv94q46P5oDbNiBMCKWPf1HIBQ6KpIJOl4A51DNyes7QrCo4zgvdcRx+4FQvypGqAlXRA4Jv7sjvZSeX3BSEOPGxEqw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

When a cgroup is at memory.zswap.max, zswap_store() stores the folio if
shrink_memcg() wrote back at least one entry. A large folio adds one
entry per page, so the number of entries can keep growing. With a limit
of 16M, reclaiming 2G of 2M folios took usage to 260M.

Store the folio only if at least one entry per page was written back. A
negative value from shrink_memcg() means that nothing can be written
back.

One call writes back up to 32 entries per node, even if the folio is then
rejected. With one node, folios of more than 32 pages now skip zswap
until usage is below the limit.

The check ignores the size of the entries. Usage can still grow when
later pages compress worse than the ones they replace.

Fixes: b7c0ccdfbafd ("mm: zswap: support large folios in zswap_store()")
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Changes in v2:

- Compare the number of entries written back with the folio size instead
  of checking the limit again (Yosry). Single pages are checked as
  before this patch.
- Drop the selftest, which Yosry found a bit arbitrary. Nhat, I can send
  a new version separately if you want one.

Limit 16M, one node, lzo, zswap shrinker off, 2G reclaimed, half of each
page is random. Usage is the highest value read after every 64M:

                                                    base   patched
  2M folios, usage                                  260M     17.1M
  256K folios, usage                                262M     16.1M
  128K folios, usage                                186M     16.1M
  2M folios stored in zswap                          25%        4%
  256K folios stored in zswap                        46%       21%
  128K folios stored in zswap                        62%       51%

Usage can still exceed the limit in three cases, as before:

- A store that starts below the limit can exceed it by one folio, for
  each concurrent reclaimer. That is the 17.1M above.
- Later pages compress worse. When the first 1G has 128 random bytes per
  page and the second 1G is all random, 128K folios reach 379M and stay
  there. 64K folios reach 189M and return to the limit.
- The limit is lowered. After going from 256M to 64M, usage with 128K
  folios is still 256M when another 1G has been reclaimed. One call
  writes back at most 32 entries, which is what a 128K folio adds.
  With 2M folios it is still 256M after another 480M, because the calls
  first only clear referenced bits.

The check for a negative value is for "[PATCH v9 03/10] mm: zswap: Store
large folios in batches", which makes nr_pages unsigned. Without it,
-ENOENT passes and the folio is stored: with patches 1-3 of that series
on top, test_zswap_writeback_disabled then fails.

No Cc: stable. v7.3 and later could take this patch, but I have seen the
problem only in synthetic tests. Before commit 6f34b4126b8b ("mm/zswap:
support batch writeback in shrink_memcg()") in v7.3, one call wrote back
a single entry per node, so with one node this would reject every large
folio at the limit there.
---
 mm/zswap.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..0518441b1eb1 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1403,8 +1403,7 @@ static struct shrinker *zswap_alloc_shrinker(void)
  * Scan up to SWAP_CLUSTER_MAX pages on each per-node zswap LRU of @memcg
  * and write back the reclaimable ones.
  *
- * Return: 0 if at least one entry was written back, -EAGAIN if entries
- * were scanned but none could be written back, or -ENOENT if @memcg has
+ * Return: the number of entries written back, or -ENOENT if @memcg has
  * writeback disabled, is a zombie cgroup, or has empty zswap LRUs.
  */
 static int shrink_memcg(struct mem_cgroup *memcg)
@@ -1439,7 +1438,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 	if (!scanned)
 		return -ENOENT;
 
-	return shrunk ? 0 : -EAGAIN;
+	return shrunk;
 }
 
 static void shrink_worker(struct work_struct *w)
@@ -1522,7 +1521,7 @@ static void shrink_worker(struct work_struct *w)
 			goto resched;
 		++attempts;
 
-		if (ret && ++failures == MAX_RECLAIM_RETRIES)
+		if (!ret && ++failures == MAX_RECLAIM_RETRIES)
 			break;
 resched:
 		cond_resched();
@@ -1635,12 +1634,17 @@ bool zswap_store(struct folio *folio)
 
 	objcg = get_obj_cgroup_from_folio(folio);
 	if (objcg && !obj_cgroup_may_zswap(objcg)) {
+		int nr_written;
+
 		memcg = get_mem_cgroup_from_objcg(objcg);
-		if (shrink_memcg(memcg)) {
-			mem_cgroup_put(memcg);
-			goto put_objcg;
-		}
+		nr_written = shrink_memcg(memcg);
 		mem_cgroup_put(memcg);
+		/*
+		 * Each page adds an entry. Store the folio only if at least
+		 * as many were written back, or the number can keep growing.
+		 */
+		if (nr_written < 0 || nr_written < nr_pages)
+			goto put_objcg;
 	}
 
 	if (zswap_check_limits())

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-zswap-max-recheck-7f41b112336c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>



