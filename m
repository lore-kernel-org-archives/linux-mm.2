Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35936606A330
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehGgZ9lX
Received: by kanga.kvack.org (Postfix)
	id 2F2716B05B2; Mon, 21 Dec 2026 14:36:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A3C06B05B3; Mon, 21 Dec 2026 14:36:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BAD26B05B4; Mon, 21 Dec 2026 14:36:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D2B756B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:36:09 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 452D9A703C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:36:09 +0000 (UTC)
X-FDA: 85568996058.12.DA9EF33
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6E3471C0012
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:36:07 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ehGgZ9lX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of zhangjiayi1014@gmail.com designates 74.125.229.8 as permitted sender) smtp.mailfrom=zhangjiayi1014@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797881767;
	b=1mWXZsP1wuNhXeA35POg0RsXvUyA0afgnrBPmc+JetXRxKVnKIpeDeXh/3mUkOFOKBYCbu
	a48SdARwXseLdL0AQZ5uYgLvlIhYX1X8r/Kqf3WB61Z8y71r46L+SPyK07LJmy74jqigzq
	GjGAtxpmO66IcWGd6PmsWp/63x4c4gY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797881767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4kXNuObVFYSRQvUetTfYy3Tck0EZFV3bKi35/t6SPX4=;
	b=6s3/PQTSd+OVRse55WFupTQ4tBzMuHg9LnYksxG+lSPo5ogPHP4h2k1HplvY7VAOkGh84L
	EGIn7V4zAwlQGErvH1MfCvEWqjkneY94B7Ux61SmRhYReEldPscbFPrGDqPhKlWYD7SSFI
	t8FQIHuK8vcpGbZH7M/j7JQkmkfd9cA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ehGgZ9lX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of zhangjiayi1014@gmail.com designates 74.125.229.8 as permitted sender) smtp.mailfrom=zhangjiayi1014@gmail.com
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so14123eec.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881766; x=1798486566; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kXNuObVFYSRQvUetTfYy3Tck0EZFV3bKi35/t6SPX4=;
        b=ehGgZ9lXn1fS2QDOzW1XVAI/fX8Ht1P2NTtaQRnvY4ZO0eE4ySsI80L/hpGyuy+BNW
         S3SuNQSVvlYpaLtFNN87M42GTXPd4SsSoQ+XUJ0QUmXOB95qY0zUQ1nRe2dOVQcxvj+7
         v2Xby0ku0XDeCQsiOAAoxaZErrFPCqj3IWukBChE9/yK5JK0yWrKawaStq/Bt2faD7h5
         DR89lGJ6JdkTJQDc4DSuj+Lo4+Yr7G/1ttBtxGzTM9Y5/w8ouagS7hpIfIo1ySil+sU2
         11Yb/BDHJcbC6Tq5qEiZzK2k6Gy7Mtz6vyNwPf+4Fuplt8igv7LFc0hayDX6NmpJtglC
         tpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881766; x=1798486566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kXNuObVFYSRQvUetTfYy3Tck0EZFV3bKi35/t6SPX4=;
        b=o2Be6mJscCxofl5hGH2P+kDL1jElKZcScT6xGm6y31PYEqzJB/r+c8mrg0pNWyXGL8
         chN2P88+ieGtUJPCpEer2uSdJrdd/BO5H4yEJkTbDGvS7y8C8AjpLdv/rLteLmcLjhyV
         Zidefzjiq31G/p1jBivLhw3Gs/Yjux54xq5SqeV/T8oU8tRFCszaliCdQYh80HmgX2FC
         Xlp31GxQQwpfOEN9PPNkpXkBU9haLCbeLoHRS9tzWIc2bVWmtMy9oBGsrHHQpK+t8IFw
         H50n2Flc4mfFfvJ8Nm6dyszxEuDM8w0ZBUQ2WEtWOIXe6wqsQxLemqfjqdK2Aa/F4+mF
         vZ7A==
X-Forwarded-Encrypted: i=1; AL+hErFg4W+Yr9k0F/KU+HXBzpwkYJtXL9nB1yFWB2w21JnV6nf1pYorU8UW6cP2O8U2WdWQ+72jxPrmiA==@kvack.org
X-Gm-Message-State: AB4q+uEjoAM9Tvg7V/z1/dR3pnf30Bp4OSuT0aUdH/QP5oi73cUNo2Je
	zA+BcgT/7MgV8gv0zIwLVEaUj9FUkmZDtFAXO7Bz2Ip0oXmDgN+9ErcB
X-Gm-Gg: AZFdTZcFyJvh3EXYsPr3bTeZI9UettoUo4lsRB33wZ8QPTAH0+8qsBa243zm6rBvfvD
	n3iBuSkYrLCVTz+iAWfb7ue00pUVpxEIDB/qFZzQEgUaUV4fbc5rZeqbbpobwwQ4OOqR93NsNDf
	djCQZzQScYvTt3nw64QD4BeZPM1fT41CZe6jtW7lxtdp/cA9CrSSX4VNFmGF2RpQqbBURT7Ra04
	dJUJFLsl5ebSU0RLv1hjE4DoZZrF3kN+hhBsI4mQ0mIttNvGuIg1Su2HNB66A4mxsZQX/flHuDU
	tjz9JJ7Wlg1WQXNOhrIWxPxD9B0VU7vPOwLJ/2RCbN/Bru4+wUFKkMf71UKzbyFYBseCDXYDIAk
	fIcrn+LruDtkPOXB21VTKrmEDOvxDyNnmre/XG7h+hQGVBR2C2evFlcPfprcZbfpdXJnVaZfHZa
	do+0X0CqCephMMf0H91+bIwAhRT3V0W5Y6XJMOlWjbHazhReOHPT75dslrrxejHAhZwGm4X9z5M
	GScN7t/XMutaM+PkNCY0hEpifzEt2h5kW27lqUWfg/LYb1qJQVBmVE8wnPk0XtEZr2TqmjqdzQt
	EcKlpIExk1BYdY6g8FSUaPPccm5GUu2WzGfJNX6/gGH2bfKlxyIaQcA/BeMYeJzWIIEceRbgEcM
	ZOw==
X-Received: by 2002:a05:7301:e04:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-38a9a4d2628mr11969578eec.30.1797881765903;
        Mon, 21 Dec 2026 11:36:05 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm26917441eec.18.2026.12.21.11.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:36:05 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+aae8bd56cc1c38d50ec4@syzkaller.appspotmail.com
Subject: [PATCH] mm/shmem: mark lockless accesses to struct shmem_falloc
Date: Mon, 21 Dec 2026 19:35:53 +0000
Message-ID: <20261221193553.2875942-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6E3471C0012
X-Stat-Signature: jsbdshm6g7z99kyen6z9dbfowbcsjkrd
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797881767-381949
X-HE-Meta: U2FsdGVkX1+BNF0AL+AUVSBEOx099qxj405ZbCpgMKe2OhtvgnueZOHSOiiaRu16HfLVpmNftwej+bBjJpqeCn/ofeUOK8+mPoa9Cn4eR9SndlgWmaMdaUAEbYeLL2ir13yj+zjw5dMKUWsVlHJTLvQa0y6OZdIC+0USSZegs4TweJYnJqYn6RBiFrbCzg0Xr22BBQQ0zwH8wt3cJuy+LPrsgzv2bhRgD7tjZTxT3m1Z9Oua5wJl9qNWhokGklLVIgdCmj8rBpCXrko52XpKuCCry8b8QCKyEHH4d8aqyu2L1n5VOBUpk7mlQ/a9jG/Mwi524pmMl0DXB7H6TUhjZjk8nebesrsUJNmrJMk0yVq2SGOWEw8/t0PNkcf+93lTcsw8vWYoDCUDPYI8HBrfzGxRPZSgmBDzhBY8OHQJFG2rJx2/XKe7Qaq/zmtZc18rhqz6avR4TC6uORRxzqwOqV65B43dOzCV4Ot5JSxpUEvMz/wa0eI7vreboVnu5fKteRH0cvDslpucWVyBz8vpq5UHGgDUd6yed8pdrNwLkQORR6xZRKno9T/vOMPfXMjChl7Ecthw/fT8lIp37Da8xWad5666rJl9gSWDxvrERDdBm4qqJjbMiSy26Vu5cvAaF8kKzGptsupuOiV46scyc1VihP0yy5jPlMwIUgZ9ufjeuWMKxn3XWkrvuWD9EglicbrylOTngliBwHC0SpeyANF08bTlhicJEM/1f2T8KjioVQJfHLUHK+NbC6H8SM0BKFwJFLor3Qj6ZvXmd3lnWCSVQKpsHyNggbqjhpsP5eVfIQhoKIyz+spCyNer2UluNLY+Z+RcwRe2OiSlC/OZyT2+Zfi6fZVF/gsR3zHd7l3xkWuPHrrchJEf5E7b9hgO5p7r81i8BrUjCROUYUANK7K4B8P3clArtMgSArubZUQEwwzVddyuIZgwwmZBqSR9L6gf1II/D8oCSerfC8A
 vXul0WPT
 PtyeOwxng3xrBTIXcIwHVO8mLJr52DTHvRaCvYuQ1/5m4JTAvb+ZUbn4loEb3vMWU0gx0Xm17+MFS8TQAB6f7vOhJzMfZnSmaGTwqNXbQVohHNqouMGkU0r5+LPmKPj0UGk6qmJjSEzv7h+wuEsMSUHYBK5OAJCNKj2xH/nyIX13Vs1WGKeSgH31wKG4DmTLux0KpDRzvwCVnfoLrYEZWmJVO+/L/n0GuCy8lY8/HIKtXjrBygyJZxM38LATSRnUkcOBT4zlFFW/XLK0nv6lMem+nKy1YO4omezFJN5BO3ztw5kdrzrTvVnCbSPsN7r99KK6lCjTempoqB96W4N+E5mmBVFVoNZVBNTI0XutIxLxq/ZUyh9F+WAvAku/5VRYuZrhwIWmwdRyTlhQpysGqcSH/NqczNXmBsNoO/m+xR9MsjldSrk8flbNT82NCkD1G2OEAItbxnRejii63C01zN27vG/wEc3ApxRcWzzn9WewuzGzw+4pG+t09FnlBMPGVqAbSQLUdc8AUHuC6/mklGJoYK6dCjCihmfNII7W4vIcGiIu4czd7PDNuR4wuFHF4AcU3I0qpr80FNkQAXlZ+rnM4Dy33691mO060fasOnf4VtmjvV54JChaff0BRnGHCSt+fWCMmC9zyhWVJIWj9U7igPk2iHAJhEHUV3bw3a0ac2CPmZMxg7pXkLnXIp3rpw4Klx5cd+h8+lvfPOgPkOfojdhZXdR3HAd5rTtm5c3zMOMVnO1c81FLkFzVMLlY29Mcl5Ck9if4azPPYBZrvXwUd5WdlmJAEE6PTzVaJOrcgaC5AT/9mafihn5Bb22i/KBHn9ZZwqx0Tm1NuU1MLXeJHPjvbO3+J5NRfMyu090xLBfVFTth+btLCoNVgZOL8fDrpqK9kbL7hm5FrRWerVIC7Xk3x/UyU2whyGNXggykOpnIzvQsk7TcyPyUGTHGy1HdftP8h0o35Uj/UarYGzc6Ix0Lc
 RHx4QO7c
 2m9XUbC8gPIbPTxIl5Az1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_fallocate() publishes a struct shmem_falloc through
inode->i_private, so that shmem_writeout() can see how far the
allocation has got. shmem_writeout() reads next and updates
nr_unswapped under inode->i_lock. shmem_fallocate() updates next and
reads nr_unswapped without that lock. KCSAN reports both pairs under
one title, for example:

  BUG: KCSAN: data-race in shmem_fallocate / shmem_writeout
  read to 0xffffc90005897e20 of 8 bytes by task 8505 on cpu 0:
   shmem_writeout+0x307/0x9b0
  write to 0xffffc90005897e20 of 8 bytes by task 8506 on cpu 1:
   shmem_fallocate+0x764/0x910

The race has no functional effect. shmem_fallocate() advances next
only across the folio it holds locked. shmem_writeout() holds the lock
of the folio it checks, so its range check gives the same result with
the old or the new value. nr_unswapped is only updated under i_lock. A
stale read of it has the same effect as a writeout that comes just
after the check, which taking the lock would not prevent.

Mark the accesses with READ_ONCE() and WRITE_ONCE(), as commit
5af3f83dcf2e ("mm/shmem: fix data-race in shmem_fault") did for
inode->i_private. Zhu Jun's earlier patch took inode->i_lock instead
[1], and Baolin Wang suggested this marking in his review. No
functional change.

Suggested-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reported-by: syzbot+aae8bd56cc1c38d50ec4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=aae8bd56cc1c38d50ec4
Link: https://lore.kernel.org/all/20261111084155.80971-1-zhujun2@cmss.chinamobile.com/ [1]
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Zhu Jun said on 11-12 that he would switch to READ_ONCE()/WRITE_ONCE();
no new version followed, so this picks it up.

Tested in QEMU on v7.4-rc6 (292ac9b693fa) with KCSAN (strict mode,
reports limited to shmem_fallocate and shmem_writeout) and lockdep,
using syzbot's C reproducer and a swap disk (shmem_writeout() needs
swap to reach the check). Unpatched: 123 KCSAN reports in two runs of
the reproducer (about 14 minutes), 58 on next and 65 on nr_unswapped.
Patched: no KCSAN or lockdep reports in three runs (about 14 minutes).
Built with GCC 8.5 and W=1 without new warnings. The patch applies to
mm/core for-next.

AI tools assisted with the analysis, the code and the changelog.

 mm/shmem.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a571310..0c0a1de 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1941,8 +1941,9 @@ try_split:
 			if (shmem_falloc &&
 			    !shmem_falloc->waitq &&
 			    index >= shmem_falloc->start &&
-			    index < shmem_falloc->next)
-				shmem_falloc->nr_unswapped += nr_pages;
+			    index < READ_ONCE(shmem_falloc->next))
+				WRITE_ONCE(shmem_falloc->nr_unswapped,
+					   shmem_falloc->nr_unswapped + nr_pages);
 			else
 				shmem_falloc = NULL;
 			spin_unlock(&inode->i_lock);
@@ -4012,7 +4013,8 @@ static long shmem_fallocate(struct file *file, int mode, loff_t offset,
 		 */
 		if (fatal_signal_pending(current))
 			error = -EINTR;
-		else if (shmem_falloc.nr_unswapped > shmem_falloc.nr_falloced)
+		else if (READ_ONCE(shmem_falloc.nr_unswapped) >
+			 shmem_falloc.nr_falloced)
 			error = -ENOMEM;
 		else
 			error = shmem_get_folio(inode, index, offset + len,
@@ -4044,7 +4046,7 @@ static long shmem_fallocate(struct file *file, int mode, loff_t offset,
 		 */
 		if (!folio_test_uptodate(folio))
 			shmem_falloc.nr_falloced += index - shmem_falloc.next;
-		shmem_falloc.next = index;
+		WRITE_ONCE(shmem_falloc.next, index);
 
 		/*
 		 * If !uptodate, leave it that way so that freeable folios
-- 
2.53.0


