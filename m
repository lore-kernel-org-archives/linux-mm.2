Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02FB2606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oj6LGiIW
Received: by kanga.kvack.org (Postfix)
	id 05A886B05B1; Mon,  7 Dec 2026 23:43:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 010A76B05B2; Mon,  7 Dec 2026 23:43:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E652F6B05B3; Mon,  7 Dec 2026 23:43:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C5BCC6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:43:48 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B9E6C1A0A91
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:43:46 +0000 (UTC)
X-FDA: 85519572852.12.E264E31
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	by imf10.hostedemail.com (Postfix) with ESMTP id 78E3FC000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:43:44 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Oj6LGiIW;
	spf=pass (imf10.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796705025;
	b=SYYVh4Mp55qOcmvRKoUCMpYvBcRMLlcwxDG6sg7IaLBVgYOF4bQ+/4k2jBcKDQReVjWUNP
	8oogsQgpZLq63gDIsOJRMKNHEHSijaHrOKusAqKUjIqjuAtshG/D6SuC2T1scoXkg4CpzC
	0XyWzjFo2/EbjYmJh8fL2z9J2T73G9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796705025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ZLOkXu2Lqy1wHYPPif8EXI6LcUITT0Em+eTymT/9ztw=;
	b=DTnbPTfWeNk2FNXqhDciV6f7FEphcEHyQi9BKFhE720HCr0ddpsCNGffCy4kY1UaOrY97g
	5XtiB14DDAoKk2XOZUTEu6REydzZGEk/Z8IDnLhT+PdmJHeU1p52mP/piOCr/Mj/DXHJUc
	rUWfXAoHWOXY8hNRGQ/xnr0Vx8m1Zeo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Oj6LGiIW;
	spf=pass (imf10.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eI7lmJB2wky9K7owq/y8PcNqEmGKiRB+l8ho2JKxXgI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796705022; v=1; x=1797309822;
 b=Oj6LGiIW3DEataNjprdYKfau3pk4q7BFp1irZPb5azz0Ro0oS1dPYR5RJQGVX/p9+xE0EKjb
 0E7v+mYvjByNyPRAEZrkfg68vlilYzBMTSkZ+7G6vXElajs+E3nQCDuMPXz49foP9mKVaG2sP+g
 tiNUGOhR/0hKcAdzVXnSjA9A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ce3f16722970af87;
	Tue, 08 Dec 2026 04:43:42 +0000
X-Mizu-Trace-ID: ce3f16722970af87
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 08 Dec 2026 12:43:05 +0800
Subject: [PATCH] hugetlbfs: don't update i_size and ctime when fallocate()
 is interrupted
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBPMoLSrRAu1sSYiQyuC6O5ZL
 d/i/wsiBsIITXZBwIMi+SWhyDOwo14GZNQng+CiKgSXzPnAnJ5nb/WGrFZOYCmV4aaH1KwBHZ3
 fr+1+x91MaLd3Avf9AFzvGaVxAAAA
X-Change-ID: 20261208-for-fallocate-79f2e389b0bd
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, 
 Mike Kravetz <mike.kravetz@oracle.com>, 
 Hillf Danton <hillf.zj@alibaba-inc.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, 
 Hongfu Li <lihongfu@kylinos.cn>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705018; l=1295;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=vNvjJvUKsc2TCWtWFsSW93UofJw118icPh/kYhpNGSc=;
 b=6hOGw5ScnS51F+tDksnZO4JqihTEBEr1mPKOxCaQSXjaFRLh69Fg8kBKhUnCfS90UevP8DwXz
 lPXAPlX6TmWCZXyvi1NchGPdG53WPrtL1prMdudjgDN3eNLuVguXspX
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 78E3FC000C
X-Stat-Signature: a6cj3e6gnyeqqbzhxnt8r73kuwbc4jq1
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796705024-835193
X-HE-Meta: U2FsdGVkX18k801nqjv1895ddky+k9YHurveMxPzHpbQh5d2UPFuz+AkU1I++dMhpEonkNDWhLtSVyB6b/NrYMougkzIBnErw21i0+hgHNlcDavFmBJT5/VwhFaJ82/hefO4CLIjuydACP8DGa6ag3cNnmD0ZiCKNJuaxyYBAmwLzi5QNqgStWV03i5xxZ82MJe9mPp2/Q8DmqR0o2OnoOucaNFanQcH9DWbOJc9GFkl8vpXCqNWD+pTX0/wTTMwbzM3r1RoGr04PLBgLEbS6ZIhP5thvTSkZ8BVfAneRB2/YLDnBAxaWcaPTo6iR2XZHWz/0aOgnrjlAy5TQMfBLaRCQyPJ5+i/KPhIgUuKqoq3Q6rJ06iEafEb4eExrQwtSILAvW0osGdG+U+XGidf5ay4fkQhYzetUO8dViJiUhHHJSXKdUGVIecjej31KjwfGkf+9T/eH6evmmwDhRRIomXlAdidI0QYrlhKo6FriP4LAPqIwhlkpmiYqztn+/cV0qth7AklsUc7QXfBoj/qPQ56oRmnXd9nhKCX2SgYHRArxPgO0O5qxs+b0nDTMg1jOCavIoZp7WjCFdNxcvSKHN2WU16aR+FUihLE6BrHR7WiytgHZDZOwkAithsXqKav3jDTethPiyq9i6iLDo3BQZxhxxSQuLOHgYzNhyx405evfKOTqdNtz0s0iQK351R2iyQoQtmCwS8+R2DKIZn59yI6e2gBMEmdG4sGumnEDEL609b/NWEhsoIXAw3B3mAJM/igtBpm2jDGoB9pbk1pAyfxD+7nPy1q2Ny7q476baRNmjuk5uqSfJzpv6vIaBcnkfI7MsaVa31nYtL3mCHTPlHKlowVh/zQXlxy63w5XfhS8wYGCh+WrT+mWCYaGFQ5A3DhmU10u3dm0UKIHVGGJEfWtOWMDixgGFAM+j1jTvDh7W5w+6SUeLiNS+zyJR8gin1ARhvfneejHB3sBsm
 2vzj+69k
 Atw2QDIzX32bKaG3rzqdO656HrOAR3Sn3EY03Hse7U+YIeh8VkW5mgCiIGIHwXBTJD/Ru+gplkGOegU9Gd3BBXBW6uGqnVCdL0e/OVqyQzR5jlEplCD4HCXZ/w8Fs/qwyMN/EqQhUG7erEf+7HKFXli2sn4ckAKDAcOQTqwTxqoVRoFSrQ9Afc+B/utWpFppnVZm7+YgeMCnBQXVwvN59ONgFZ2we6RjXDtug3L4nsO2M8M6YcgObQANKkGoLkcVDpDFE4FE2uFb9W3DrAekVOHFDAxWpDX0Tdb27BnxrLpM2iD7Z/6i7bws4E0qCBJD1t1IB3wV/O/oJoHP49ohlrkzIxHIl1LYD2x1cjiISL9mzmfULRMAC4WfA8Q07aaQ5tPBD5BsLSM2iSNRqXzkN5zU9/aR6Vdj/7Q093ZvFGhQU6e0XXWOXa7MZz2OUlnUbWLRZGx5FOOUQquZuVcbtZ4P0GlvPt4bHoHSQ2RL+yf7IUftoOZhhVJzc+GgCbTNHWE+DQ8K1yQfkI+9cQbP+wusXVPJF9jUli9H+NaQVKkU/IzU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
breaks out of the allocation loop: the post-loop metadata update still
runs, so i_size is grown to offset + len and ctime is bumped even though
that part of the range was never allocated. Faulting in the unbacked
range afterwards can fail with SIGBUS under memory pressure while the
file claims to be allocated.

Take the error path instead, leaving the metadata update to the case
where the loop ran to completion.

Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Cc: stable@vger.kernel.org
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 fs/hugetlbfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 6d31af57b74e..90e5c304e542 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -788,7 +788,7 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 		 */
 		if (signal_pending(current)) {
 			error = -EINTR;
-			break;
+			goto out;
 		}
 
 		pseudo_vma.vm_pgoff = index << huge_page_order(h);

---
base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
change-id: 20261208-for-fallocate-79f2e389b0bd

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>


