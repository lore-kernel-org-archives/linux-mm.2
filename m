Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC443606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ge8tA/gV
Received: by kanga.kvack.org (Postfix)
	id C639D6B05BE; Tue,  1 Dec 2026 04:07:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC3CE6B05BF; Tue,  1 Dec 2026 04:07:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A401C6B05C0; Tue,  1 Dec 2026 04:07:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 67B5E6B05BE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:27 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 81FE0140DA0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:26 +0000 (UTC)
X-FDA: 85494835692.22.DA2FA11
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf16.hostedemail.com (Postfix) with ESMTP id AA09D180010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:24 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="Ge8tA/gV";
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.41 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116044;
	b=iMdHZKwBXOgU6jk3538QIpY6ufJSTleL6hIdxG++bWXhF1QzXd8K8A962F6n6KIz2sAzXJ
	rLkMYrUnhDQtClisrGTxitjclAZcL5Wnjf+B/+HDYJ1tWyKlb0FEeQZ2GcCaFLDVraOopd
	g6rqrNG9eIEOP4Dc/5trH10AzjqUrLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
	b=1I5y/xl26mW4OZwH+9plF6i5SiA7PXDPCOKax9Sp3lJBLLxJnR94Xpno1gkUhkn7NUisNT
	w+4nvAXyBobnoNYVBMScsBslWaSdxdYfo/YQ24pdWM90Z93SUiZE9tILBkFFsgtA434dTz
	i21iGiWPvd441KM+DW4L7MBHZLlfehs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="Ge8tA/gV";
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.41 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1306425a91.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116043; x=1796720843; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
        b=Ge8tA/gVwmRxaALleQW2WMzAW5klYmXh7AOYbE507t4NoTpn+gBGY/lP2LO/82NFsP
         ckkhmeH8UXI+BIi29Cni9fQXPrGE1DbipeshkAm7E+kW7H4wGoMMqjYTVbMMB7UKS1de
         3tBio3CXxkpKja3PVsxOc726vMPAoEIOgDT1o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116043; x=1796720843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
        b=MlTLK+1/meMMaGJxEwY6VEjkUYz0d9fCkOg53tn3onE0+kz3cUuSEt/2EYkm2woCoL
         LeJ4hehSxu286luR9WLDkPVN89oQy7VxSKNRIeWdv09TBHpZ57J+qK2e2qdyAMZuUXn7
         iGdRUBvTu1d81+D2pTdYMUVi/lZ0mo5YScakP+jGd3AlVE43TlE1t8cpIuxJ5AfUMWdw
         8pKO3x4OJK00urwjLjea/6lnlgeNFSvV0bzDS2DWM0hGLOWu2y28+SJ6VspaLHqeqAE6
         qc9NeEgh6IRFPM2NoGYLBqhtU0SgIBnMJDYBwnAWu8Y2LIG3SFTGxvuq9zF8Zy9V7RQB
         fsQA==
X-Forwarded-Encrypted: i=1; AL+hErFQ+OgGTrzRuD0Mi7ICpm5fSpVQNLyNkHYeNRT42By4hUfLdCzi/GwzJAYF1ioDfJTSLLArRiIMpA==@kvack.org
X-Gm-Message-State: APuU4Z/MMOf4xKn4u2+y4k0qxyFCOkWSD0I41AXxbfyFBRqUavYroIbU
	gaiP1A9OGGt2V5bSdnZH9QQLYMt5a0zhtW5UQJmcMtusJWgkztzCMsRDb7AGt7VBhQ==
X-Gm-Gg: AZFdTZew4unqaQwS/C4Svv7IECwLs0HSTZPGVk+Ze0V+27BSBciXzL1PwrkKMyTrctl
	Pnk4D6FvPlSsZVGR062hSJyriOpCXo1mmxCb5+cpjRczZ7kUs8Gg+fSJ0GC3DBrc6GjBb7Oums/
	dKdwJiUdEMql1hYqa++y5N6/SQBTpfVXEtJq/yhJb63vZWeJ1dbOPe18DGF2qb+l/ERW9NqyjKZ
	g06K9iCp7m1FGIVH/TPukHr/rphdtInVebhj4+n8Q1HQWWXQMYUKSUZWQ6IKWjEdbPRgK1vV1qQ
	ILT4uen73WtKNIZyMQUAnK+Np6YP0jCrZuAE9hYPQCIDNw+UasUBsELN/pHN8I81Co1gPvDJBQ1
	ve8gL3CHuxB6JvP8JAeT7jb2bOI7Kv1LbhKLcQCdmmF005eQsv8cljiegOQ8BtF3yX7WdMN1VEm
	1NUnZ8F2HgyAwoG1LT+KKqjXZFX9EZ7Tz2LVEpyzZvR90Jr+TriokBOyLnkSPVJWy5SAFb31nyE
	8zb2UMxL8zvQOvZgOuTT/Y/PHAsR4ibtkqnn/uXjjfihVdoEjDToU8nYArljjeU1XHkWTAtEepc
	RGx9kmnwUfjsyHDoMd5FpWCvLYYXCqk5NQXlA5sQ7XLL6yltNClntS3BplWIPMSfM7z29yAunYE
	3ReVUlDHJiD7a9C12Xg==
X-Received: by 2002:a17:90b:388b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b41c982e09mr36619599a91.66.1796116043570;
        Tue, 01 Dec 2026 01:07:23 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:23 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 5/7] zram: create debugfs dir after register_blkdev() in zram_init()
Date: Tue,  1 Dec 2026 18:06:38 +0900
Message-ID: <20261201090703.1040645-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: AA09D180010
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: eg4ogg6464ybcfmnqiiig71f3mg34o7h
X-HE-Tag: 1796116044-890518
X-HE-Meta: U2FsdGVkX18jt0CoOpx2bHWKwH5M8/vvU96P4v/nzHbL9VNKKyQj/XPu3+M52dfjxa5JFVuwZdVQM2s8oHesc3htaDk/IpC3vV8kh8P2Ky8UYUt5hGRop8QgmJgZqOSg0UFdxNhmcit0SiHnjZOJrxcK54vAJ1rWmg0A17OEEjHlUphxJ3vGjvULKAC35gv9AZlWWnFbMjOSEruhqsDg7PbmFvtH9CtP84K3U3k5njj8XV2wFA7sCUZ42Kz2/ifgb/ybJyuN/2lcLmeYsmnv5w3QNqdt0E0NySpKfEOlFkAAuakzFgPG8EYlu0CZmECswpHd3ZzD1U6wbsf2damx8aCU34C1XI+KSfJcf2hn2KrJdKsgH+QEIhkhnEc/1FNhENOoUJPK+beMeNKr/byy1d/eJjBqNmpffs+8pPNuoPGLRSTdAt4Vy/pt5yOmcGn/+bzWcTXXk2ZSUe9VYnlIGCseTxe0V4GnTvOd4TDMIuQgGIq6RGYi6IqVfbRn5+NYEvXVdANgTlH68d2+0oIqmJ7C7F5KYNiqfe80QWZHarX6zT5lbdM6YveTZ8zeb+Jte0fDugl8MIE3vUrOOi+1HWnhjxiM+c9mB4IXk4P0SIpbQMAKJ1kOG4jrERol645ep8u0hAEhnzqHWv4VQCI2S8lOiaLSphSiNaxleDVqMvEfGf7KHYfGeFL5cwJCqYR0CWLK0Lv9E0JhOIOmMIn5TsBWeCfmQikQp+0ftXrPcKhe4JRop9ZvwJLd/ahZNph91K7RVuzBAt9yiwC6EowW9Hs8ocQWGpuwzsTGAgLWLIFBjKI0t/kb/y6bqBo0nuf8E7Z0m+JkRIUPzvj/wKrNgCYsmWuLqEpobak8xPhuSBRLFVzjVgzyiNxlgTcA6UIf/cegzElKsqU6qyn05dNLfcHSfd5xYNM5qIYn5ogQHkfTcg8V/+QGf3XRAx5Op1IfCnpZr6CQ8PFKJHbg1fJ
 39IsIE5o
 2xVuhsqC+U+vnqPBY58e4JZiu74EjjZZmAShWUFXEcRQfG3ZPOPRTlcKGVBCI2Xaz42gHHucmSUsBEx0r75nHjCDS06f8U5yQUSLv5tUWYT2HBZMzel04kZ2+XyUr40UdZHXaWg+N967tfHeeY6Nh/WAscS7nVcVg9/BEGjzJS7CN1ZIpsySw1nZj3hFKFiXiyNcRwl9q+cGJooId6qaDVEHHxmuxQ0ATGAWNxyQo8+IC300LZYLId1MF/rXqyz6P+JfN8apY0QCJAgxuSbl705BRJr5KviDtHuAlzDDzHXFI5gcsWCWpzp11icTao4DutaLKZZvIUz/0hBd68GhKH0LbFSUAR53X8Gkp+3oVqXVO57eVzrSSmzJNX024owkDA+8tPjKMeepQciSsN3S5IAf1pzXZ9CQTcsz+PJ2AGtlJ+sV8XF2UdJLcx95HJuV6oGdIxX3s7lnn7GA0zzO/p7KSsLQTfLh47kc5r5UJUMiDtFXjG1teUjKvBPJ6xnPuhmtv5nN+ZeIVA1fEXIy6iFx+FVp+P0yQxN8tb6U6LpAVz7NbLeCVzK2Mr0lsACx/e0xe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move zram_debugfs_create() after register_blkdev() to slightly
simplify error handling.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 9b9c21e6aebd..3a6360e1a5a0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3339,16 +3339,16 @@ static int __init zram_init(void)
 		return ret;
 	}
 
-	zram_debugfs_create();
 	zram_major = register_blkdev(0, "zram");
 	if (zram_major <= 0) {
 		pr_err("Unable to get major number\n");
 		class_unregister(&zram_control_class);
-		zram_debugfs_destroy();
 		cpuhp_remove_multi_state(CPUHP_ZCOMP_PREPARE);
 		return -EBUSY;
 	}
 
+	zram_debugfs_create();
+
 	while (num_devices != 0) {
 		mutex_lock(&zram_index_mutex);
 		ret = zram_add();
-- 
2.56.1.839.g22a8290db9-goog


