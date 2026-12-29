Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF7C8606A68A
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 07:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=clKlJGOk
Received: by kanga.kvack.org (Postfix)
	id 83F2A6B00EF; Tue, 29 Dec 2026 02:10:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 816986B05B0; Tue, 29 Dec 2026 02:10:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 753416B05B4; Tue, 29 Dec 2026 02:10:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4E1C86B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 02:10:12 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B5FC11208ED
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:10:11 +0000 (UTC)
X-FDA: 85596146622.11.43C3C3D
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	by imf19.hostedemail.com (Postfix) with ESMTP id 70B401A0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:10:09 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=clKlJGOk;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798528210;
	b=f71QiSCwtHGIf0RuFoXXGA+bh5smbD3uWVnHXycPbS0vUiZGZu330yCOg9V+stNh6ivHND
	k02gYWH701N9kqJJwSrYN0ZO0zeIlScdvMMRXEB+OH1mRSDQNcRpqppkYkhRJRuaQ+O3KL
	G7sqvMAUFERbgwadY9H/PORY6OHI+WY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798528210;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=VKzZvxlcSDdncWNFAfTIq6NlFgVNwUB6PILLktb8Mpo=;
	b=fnba3iVI9WdzdIW2lR5wIeS/qbOHVINbR/ktTXlPZE12vqqj7aIp2Y4aLd8JZ7vKUodk8T
	g9TeKl6RtzM6fFnO+qiCnRlaG9N9GmyNgek3s4x/7Vn68vsp2MKBCUZHJDWnxLlD+yjNQk
	VdNRpceAoJNtgd6dYNHOxuFQezfmZ3s=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=clKlJGOk;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798528202; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VKzZvxlcSDdncWNFAfTIq6NlFgVNwUB6PILLktb8Mpo=;
 b=clKlJGOk5kyRT3eBXvXUfqIvFdF6wNsXxm0YJbp5H6AiCkcDLWMAlvKomFTJ8u2gwI9Ebz
 lwJpX7bveCDvSKKB6UxExbKgg0aU7fQxxbTQwAXoDlK9Duy2ZdqjkkCmYqmM36xHNgQt0u
 Y92YfprtMCshTQXy+bUsErJr/8sDB1g+lOhY3oSZqrqdOS6P5SvPQ6+xV0bmeQSkzIDoaF
 PFxDUXzmwnHQcDgs4dNayK/ACBidWL4U5Sy0WWXY94LJ+LASkssaxXsWS6OcHJQbI72eur
 fuNcF2TktqeOotec7Nrdtz5xwa3vAEoIoxRn2We7n4Gouibfo7GZDjB1022pHw==
To: "Miklos Szeredi" <miklos@szeredi.hu>
Message-Id: <20261229070957.34283-1-zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Cc: <fuse-devel@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, 
	<linux-mm@kvack.org>, "David Hildenbrand" <david@kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>, 
	<stable@vger.kernel.org>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Date: Tue, 29 Dec 2026 15:09:56 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH] fuse: use FOLL_PIN in fuse_copy_fill()
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b335cc8+7741bd+kvack.org+zhujia.zj@bytedance.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xtf1n1e5uaegy77wyqoe8cy37mrtoxuy
X-Rspamd-Queue-Id: 70B401A0004
X-HE-Tag: 1798528209-857300
X-HE-Meta: U2FsdGVkX1+zro4Op+DErfmY0VJS2hJlZfcHdmcadpFxsv6MS5KV9LBWG4m+HPsCgU/qmtxwBkWQSZRfEdWt2Gos0oXv0u1HTIzONmjFaoj5Rr7xeT7/nKpWoBTGHaJs4+4XnDp3h7kfNulFXkqg/x6iuEXSRTVR8Sm4McQjxWd0HqrF7ZYI6En2/26Fls9tLxCe/1UmErrRT81HPpWHP4yj7Mm4OUFCWxc8CGH+DWqLuFAmmI1a3fiT07P4WgcZR6DSlApziIF5cP9x68vm8c1usDMMFLOVjiYsdRC2Aw7ToF/qep/juVLdgTWq5ZVROBEg8Grd1ekUPlXw2rsFiuzbOnPbMLEpSKvArM76fbfRe3Sisn9zq+AtkhPHUpMRuhI1mIZDaabjt0uXcUY12A0V158NZjTXOMqkoSf2Yzfkiib78gvHSnFZjMoQtEJizsJs0vz91UdRWO2NchFk+E+yIhdlUZAcvjbih/P2DxvnNecQBTju5Ghr/tPBrv3/zbIPxV4/ROl6X8JKLBJ+JBjoZHst/B8AZotP5HqzD6YVlswD2VC12G4y4/ROFVHUHaMIY8msbnyLl37YxkMZoG7qv1HjG/KFqzAtter3xFROfaQ8PKuqn+8i60YLPNZK12bx9yArmNDaFZiYnPXtEdMHrlLg/i2Jnt/zoNkK8kZsRKezD+koxtYds3FovtYycY3irvybBmYChznjvvT3ysxLHW+BrTTyaTDHb/2lYMdjPPXVxa6LXDywImjzBd/JEEFUm1hs2tXogLf+15V/G397RRM5deo9EEFjopsIxSoVn35PLy1kYCB01u72Ey3NH7CcO3tKex0LlP9jC8JhGq7nuQFR7KkAosX8WUu0hbWRbmN2TNMiKxYw6TdygibS7slvxPhXsUP3W7shhZcebojIKL4ouGFFE7+jyz752WEgQAyIIfjkTs29CBRMxtVvvgfqWUJCQCRnGLcGgxp
 y+MAH55c
 +z1uMUZyol0WL45IqCxYPlVaM5jxbVd4ZyNBeojUbJXTdTzHtSSrsr4a0XI4u2lT+8T6G8q0o4zGWxEJympon+mPNewFqut+1mrfspYBLeQamh/I6LdPkFJlCOAK4C9CvlX/tG+ZjGAN/j6nqUA2vDGQg4v1bTLzwXp/RacnXb6LDbmU644wBDECM+OtyPa1QCwo27e78JZmAcpWrSFTq++Yjkt+qzKQnRSRJau3mhlGVZpLQrHBTUxzoGONCWiFnKmjzUBqCUxDeCS23MP9NX2+W2Vv33wX8alDJBD/Zhi02rghafy8qaDZHnK7wm0MDzFrmnHi6j4QQiUlt2r0Q2FKEuWisw9RuBzThHMYBS73RYJYLEjLL/DKcXD9HAjyHzYjLt6+EQ2KOnvFQssJrO2EIehMNSaooRDzFK596nYdW84DCN/C0xhr6qMYimof9+NJ1KoQIx+5uZhbwCFhJVh+a96iphqgNnvXX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In production with lxcfs, containers occasionally hang in D state on
exit (request_wait_answer(), waiting > 0 with idle lxcfs workers) or
lxcfs crashes with SIGSEGV.

fuse_copy_fill() fetches userspace pages via iov_iter_get_pages2()
without FOLL_PIN, racing with fork() (e.g. lxcfs scm_init_pid()):

  T1 (read /dev/fuse)     T2 (fork)               T3 (same heap page)
  iov_iter_get_pages2()
    -> P_old
                          copy_present_pte()
                            wrprotects P_old
                                                  writes -> do_wp_page()
                                                    CoW P_old -> P_new
                                                    (copies stale req)
  fuse_copy_do() -> P_old
  returns, sees stale req in P_new (-ENOENT / SIGSEGV)

The new request stays queued in fpq->processing and is never delivered.

Use iov_iter_extract_pages() to pin user pages with FOLL_PIN, matching
commit 738adade96b2 ("fuse: Fix missing FOLL_PIN for direct-io").

Fixes: 334f485df85a ("[PATCH] FUSE - device functions")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/fuse/dev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17b2df..b4cde7632013f 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1014,7 +1014,8 @@ void fuse_copy_finish(struct fuse_copy_state *cs)
 			flush_dcache_page(cs->pg);
 			set_page_dirty_lock(cs->pg);
 		}
-		put_page(cs->pg);
+		if (iov_iter_extract_will_pin(cs->iter))
+			unpin_user_page(cs->pg);
 	}
 	cs->pg = NULL;
 }
@@ -1068,8 +1069,11 @@ static int fuse_copy_fill(struct fuse_copy_state *cs)
 			cs->nr_segs++;
 		}
 	} else {
+		struct page **pages = &page;
 		size_t off;
-		err = iov_iter_get_pages2(cs->iter, &page, PAGE_SIZE, 1, &off);
+
+		err = iov_iter_extract_pages(cs->iter, &pages, PAGE_SIZE, 1, 0,
+					     &off);
 		if (err < 0)
 			return err;
 		if (!err)
-- 
2.39.5 (Apple Git-154)

