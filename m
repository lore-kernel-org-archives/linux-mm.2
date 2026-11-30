Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB597606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZNC+MxiK
Received: by kanga.kvack.org (Postfix)
	id D6A3D6B05B3; Sun, 29 Nov 2026 23:54:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D47896B05B4; Sun, 29 Nov 2026 23:54:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C574A6B05B5; Sun, 29 Nov 2026 23:54:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 93B706B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:54:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 252F3A8596
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:54:30 +0000 (UTC)
X-FDA: 85490569500.10.6DA8264
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4C97A40002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:54:28 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=ZNC+MxiK;
	spf=pass (imf11.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796014468;
	b=rAFHwAKCEzsndDmQTUuJ5Mes/8gt456FNPXKKbOUfd+BJ6GP52KlZtwP3FkYRPt42jX3hn
	3Cso/4NLsQhZ3KCIOabGsNPCo7meluk2m34hMHwPkn1pQpSUThMbKLchjzmq7KWMq7AJ82
	0wcHKsUDlS9CKGQMMbUXAN28oStUnl8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796014468;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
	b=aw19OiUCvV443mBZSDPn+LLq5FrE+KwBWLBl+zsUisx0fgJ5JXvCENYNdm7ptCt9PaVp+7
	nWxD3yYs0WI+8L4T1SYPROQJiUBKKN2d5QIqBYLmD/aAWPPq2cDw/+WW/l8wfcWrZ6QrQ2
	Re5mZPhsmb9tNhnG851pRfUWiH4SByg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=ZNC+MxiK;
	spf=pass (imf11.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f07a960666so76463325ad.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014467; x=1796619267; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
        b=ZNC+MxiKePCJCi+e+PkW+5qud8X3qguHe/tJrAQUh2fHBpSpuPb/8YoABCkXuYN0LS
         tTCAAFiM5YhwCzMA2PQ43LV1d7H/Lb13+rx7vhLAh3bRyC0QLDGfWVlx29JkEVJT4LJi
         s4q5pzEpEhOXQmkhsE64XcWElF9XQYeKHLB/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014467; x=1796619267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
        b=mmB3kIu7VEycpKTZMSfkGrA8y7zPIge/dQGPpTy27rtIspo3Xu/A8ZNeZ1llpp0CwT
         lhzv7JDb/hB/i+Bdu/EjQtLDwLGElTG8Ymle7A9R/fTbSm0P0JBvJeCNdvooC2Fz+Q4a
         m8Pn1cX//9UTr0DJzCJOtFPra/h3pjdAs6p4qKl6v3NlRoCArky7vV68WLV+jM28L3w9
         yh57TcnuwkSdn4Btg3WTNYOJc2p2lh2Vm68Jcvwz+y+yx04+JbnmrkBt4dB6uk4ZMXwN
         OT21rRckdBoTi2+n7nzPsuiiDIMc6jvz4VVWtWlaGMi2AxBa0zTLtcxp613y2nJLpv9a
         tBNw==
X-Forwarded-Encrypted: i=1; AL+hErGDL3LX6he2t2dSw1HSNYaeICwepiRq0DoX9+L0dNYQlGsyOBcWvCOhdQiQr4CFzhKxlVej3X9z3A==@kvack.org
X-Gm-Message-State: APuU4Z8w9oW9Ree/DHq10H9DFCgG3s5OErZTm+OoBtf5votuezidsi39
	6bbrI4lD+R14mVGR1PfinqPBjXkL+0qa0YATVXq1pIIjL2Op5DEYayXTeuO3uxRH3g==
X-Gm-Gg: AZFdTZfu8p5jEHw6OBTwZmO8xnLXr+hOQvLlGZo6Ut56LlkyFb3Z6yQYZ4Ow5BC/OEW
	f7xB7egbzQnVHtwhczpa7Glzoo0K3dOaQc9ztcZr6uoUO2NegWo/c2iLb8ZPOKdqxGX9sJvUYhG
	s0ckydeK+EA0gSeuRIoNDEDv/Yt9YI0Q9UyRrYadp4zj7Yd26DZDk2u+E8x4oAVcn6GG29G94PR
	sZ8Z5mtwmSCodJ3JNOm7LoKCpsOWPKLUPoYSt01ok0Ry2BGt9EBy/HXhV9vRg7Pw6NpeDC+RI7d
	hIEp//C1E9QQXxjDOolCG7JdOoyxAiVsIVmhQdwhct3fbEh+gVL0JfCS4R3nZOH2fU1vnuSvdMa
	saoJhmO45VxftaX3i9iQ5HcJ3/MJUVTA/XWf89Xo+h7Rv/ZnPYpOIRVfYM0D4v/dvnlD67TWIvs
	sghyro/PJW+SKfsid5kTOqZMKQk4uU7KOTovn6GXc9XdbuTvd7giOGHdyo+uTkJEivQYYhsQdKU
	jGOjH9/9XcfQQdCCyI43B45anZJcBO/OozTXVaJ3M9E0qkgE0DSQ8k/ZUXuihOmxddm1dbkxNRo
	+yt2PHogMYN/M02Yg5HGIe/e26WWUsWQsV9tvkwtYAAzcmD3MBv+wZg2OKzfurbtB0hRCdz3NDH
	OvGL5Pj3ff3c6OTfdSA==
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr32477454a91.6.1796014466933;
        Sun, 29 Nov 2026 20:54:26 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:26 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	stable+noautosel@kernel.org
Subject: [PATCH 2/2] zram: publish streams under lock in zcomp_cpu_up_prepare()
Date: Mon, 30 Nov 2026 13:43:39 +0900
Message-ID: <20261130045410.68479-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130045410.68479-1-senozhatsky@chromium.org>
References: <20261130045410.68479-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4C97A40002
X-Stat-Signature: 1eejc4jjzry1or8ex43gj6ig5bggrhxh
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796014468-329769
X-HE-Meta: U2FsdGVkX19eB2Z9ulENV7CsLlrt8CRYfDKl5HOs5QceC1svuH9Hpela4RotqOUo2CCv7OHziNQUed9Y4ZmjEssNu+zS87pEtbIXJOgLVQLADmPbXsnZboDVo5NiV+Vg+Ogn6HZxdlX0w89Vk3tv+jZUwGiRzlX/7xt9ACOyL+ZDdHeumNvmu9QBQm+7dp+LyymdKw/rxBd+D7YaBM0C5PvVo/Z/8gLptwgyXTj3lBGrdkf0w3ViosnbWtMcXcm8qv17dnKvwQ6yAjpHt773P43dYBKPVcy/lLErL5VpsvO5hhfQ30hHi+9Nxxt5SlFvY/9BjgA/P0hRgvlN/gD4W3sEN/23sFi6M1NEk9g/6BsOJ6xkivAwra7khg/fYwuEyYYwOgvbXTmH+/h6hGjLlrSMjyTbB5JzDbzO+FLBEzTXg2WUo11vo8o4oxZ2Qs0HqK2KGHYUlFpeo943PaNfb4VDvYCXsDufZMD4hdwlQORSUPXUktYaet9ikK+dOvCPz0D0nRtydf3DnAhAG7DDZDrobutvbOerm17MfWRC6z9gqQgQ7g5PNx+gFcXnQIQrlxNS46v1SyC9kdtxlRqdmIxxABd0KKH5k1EY1WlzQuh8/HBn4SRPYim3hyV43/yu+S+ae8l45qkYQyDBo3Y8wjCgm5+FX4Ijfx5t0uTjDsoNj+OMc29rgy97MbNmmrCryPlcF6tReH4c0YJH5xA4vAM6BiXmoopZBR4JNjObMRzuP/pq+eEUvBVbQYSISHQ+Y6nM11ADV5RLd4KCXQEoh1CjYoWjuwMS+RTfDm3sVP/Wc9qoQsduxH+dBYKV7hJpCgCkIZdYcZiv5JD21oat5mihBU2yIr5hwBD6C+lobZEGxZuIsBMOHP4d5j683tr9hfjbfWIkZ47YUhTe1z1BG+apA6UDnb3aY2rwU2R0vT7PAA0RQX+4HNxg2MCSdiqJvcPkjS+Rdr6hILMuPS2
 FxBmHuy3
 a9qIuEbsoyWUS7VfNkPeNYEakx1yDHsBAJbIk3m76NN9cGF6I3ye9TUK+OcQDzIkFO5+Ih0XVWKYEZj5ZGbF95SJN+YEqBks+3jWhg6Gw2jgQ+s4Mul2FwekAgY0hcKj7SGH01kCYiAu08vZblEA60f15r9lLNFTKRTUxjzY1J4Jg1D5qEOqCaJVlswrDh9sXd8UIinvOK3dlR9xBqGw9GxlSqptmIuoHGu0d4Zki2MCdZyutOFtpKqNBnR1cKK6T5GbMDnPD4z9BDWkiTdtKNNSx2vB03jDx6ZCWHQOtVtjWbfNISG75tI6JNWncYq59z1njSQIW42R46mgt1zAEIPa+j+Z7pCVJWeGdlUiNWi6NvJn7tHD123yCgT35l4vfcqYlZFHpMCkik0+YVSWxAnXHQ2NL6XsarVr+KNqJBga1NTYTQzzpzeV2NSqRHdMkYHCwmEo6ZLZmTLQZhu+UDMfBCvdUnfK9s0jP6blM9saJLrrpvMPv3kBI3N5UxbelioMgJSbkryLckeXVSOA9Uq8aQWRC75lox9Qxmk49cbyM48VVZUZvKs07+9SrwYpjPt8FFKRnjz4EHTRI4Zy1TIF+Xm6Iqw3zrMKzBfxJTwVZ2rC8uPvdtSPtSrDvoNrrOLmCvhaZY1VBRHC41i84F88CNSNqDYQzv3BL+dRvC6K2UCV+N09GJgMMAHSxBbgbhAOvBlU6ULjcNqK+zb2xPi+f9g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zcomp_cpu_up_prepare() writes ->ctx and assigns cstrm->buffer and
dstrm->local_copy without taking the stream locks.  Because those
unlocked stores do not pair with cstrm->lock or down_read(&dstrm->lock),
a task resuming on another CPU with a stale stream pointer across an
offline/online cycle (via raw_cpu_ptr() or for_each_online_cpu_wrap())
races with zcomp_cpu_up_prepare(): on weakly ordered architectures such
as arm64, it can observe a non-NULL buffer before ->ctx initialization
is visible (missing release-acquire ordering, and a data race).

Publish ->buffer under cstrm->lock and ->local_copy under
down_write(&dstrm->lock).  The GFP_KERNEL allocations must stay outside
the locks: they can enter reclaim, and swap-out to zram takes
cstrm->lock under fs_reclaim, so holding cstrm->lock across them would
create a cstrm->lock -> fs_reclaim -> cstrm->lock dependency (the same
reason zswap moved its prepare-time allocations outside the mutex in
commit 779b9955f643 ("mm: zswap: move allocations during CPU init
outside the lock")).

Fixes: 2efa9e9eb4db ("zram: permit preemption with active compression stream")
Cc: <stable+noautosel@kernel.org> # depends on the zram R/W stream split, not in stable trees
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 28 +++++++++++++++++++++++-----
 drivers/block/zram/zcomp.h |  4 ++--
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index 365845af465f..d05f3cbe6d9d 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -162,8 +162,9 @@ struct zcomp_cstrm *zcomp_cstrm_get(struct zcomp *comp)
 		 * cpu_dead() from releasing this stream under us, however
 		 * there is still a race window between raw_cpu_ptr() and
 		 * mutex_lock(), during which we could have been migrated
-		 * from a CPU that has already destroyed its stream.  If
-		 * so then unlock and re-try on the current CPU.
+		 * from a CPU that has already destroyed its stream (or is
+		 * still rebuilding it).  If so then unlock and re-try on
+		 * the current CPU.
 		 */
 		mutex_lock(&zstrm->lock);
 		if (zstrm->buffer)
@@ -192,8 +193,8 @@ static bool zcomp_dstrm_excl_trylock(struct zcomp_dstrm *zstrm)
 	if (mutex_is_locked(&zstrm->excl_lock))
 		return false;
 	/*
-	 * Pin the stream.  The write side of ->lock is only taken by
-	 * zcomp_cpu_dead(), which also sets ->local_copy to NULL.
+	 * Pin the stream.  The write side of ->lock is only taken by CPU
+	 * hotplug callbacks, which publish and clear ->local_copy.
 	 */
 	if (!down_read_trylock(&zstrm->lock))
 		return false;
@@ -332,6 +333,12 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	void *buffer = NULL, *local_copy;
 	int ret;
 
+	/*
+	 * Allocate outside stream locks: allocations use GFP_KERNEL and
+	 * may recurse into direct reclaim (zram swap), which acquires
+	 * cstrm->lock.  Initializing ->ctx in place is safe while
+	 * ->buffer / ->local_copy remain NULL.
+	 */
 	if (comp->cstream) {
 		cstrm = per_cpu_ptr(comp->cstream, cpu);
 		ret = zcomp_cstrm_ctx_init(comp, cstrm);
@@ -366,9 +373,20 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 		goto err;
 	}
 
-	if (cstrm)
+	/*
+	 * Publish under the stream locks to serialize with tasks that may
+	 * hold a stale pointer to this CPU's stream across an offline/online
+	 * cycle and to order ->ctx initialization before buffer visibility.
+	 */
+	if (cstrm) {
+		mutex_lock(&cstrm->lock);
 		cstrm->buffer = buffer;
+		mutex_unlock(&cstrm->lock);
+	}
+
+	down_write(&dstrm->lock);
 	dstrm->local_copy = local_copy;
+	up_write(&dstrm->lock);
 
 	return 0;
 
diff --git a/drivers/block/zram/zcomp.h b/drivers/block/zram/zcomp.h
index 39efefc43a13..b9a2b57a649b 100644
--- a/drivers/block/zram/zcomp.h
+++ b/drivers/block/zram/zcomp.h
@@ -57,8 +57,8 @@ struct zcomp_cstrm {
 struct zcomp_dstrm {
 	/*
 	 * Pins the stream: held in read mode by every user, regardless
-	 * of the decompression mode, and in write mode only by
-	 * zcomp_cpu_dead().
+	 * of the decompression mode, and in write mode only by CPU
+	 * hotplug callbacks (zcomp_cpu_up_prepare() and zcomp_cpu_dead()).
 	 */
 	struct rw_semaphore lock;
 	/* Serializes users of the mutable stream state: ->local_copy, ->ctx */
-- 
2.56.1.839.g22a8290db9-goog


