Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8283E606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:21 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3CD356B0656; Wed,  2 Dec 2026 04:55:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A3D66B0658; Wed,  2 Dec 2026 04:55:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 296FE6B0656; Wed,  2 Dec 2026 04:55:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 10BED6B0656
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:03 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9CB3F1A0236
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:02 +0000 (UTC)
X-FDA: 85498584444.24.FCBF74D
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf22.hostedemail.com (Postfix) with ESMTP id B7973C000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:00 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=none;
	spf=pass (imf22.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205300;
	b=FN0IMbQvbyu7ALpIcP9QsKbyZpyxhUQbdU4T4mXXdk6y2W0uxDkBr4+NjRMxlbIG2uGMOR
	Hp6SEIM/v2Irs1B/aoQfCEF9i3N87kQInKaoF3pqgfhuSuUCMPQXbfIOBSRLa3KmzD5T/P
	ajDsJ0fKrhX5TX6rnPDqBRf21t0VnIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gOw+ez3FKc8BIHZHb6RmJVg5vTPgZ/hXoAJCSmb5DxU=;
	b=rPevYOvupsRum4IswwTlOlVuNpeke9UrjVS5k8oveGsFDA9EEXNKba99nNhJUstQ6O1MXo
	BhLrEPljddlE5CibPZSb/MuplA7uotnu3HJNFxoMBjWsDH/abn2MTTwO6XCQ+ONIwtA1Oq
	ny37C/g2VEbXHO4OwtgyvIhu+bnTKe0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=none;
	spf=pass (imf22.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117676905e9.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:55:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205299; x=1796810099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOw+ez3FKc8BIHZHb6RmJVg5vTPgZ/hXoAJCSmb5DxU=;
        b=xNY42HKNYKPoz5sMiUZvUMlNTfzSDyzFT4lBUIDx5FYurY+iRe+zzm5J9s7g3JuQ/h
         Qzo7CdkflO58ioFEKFJqCzbEt+pybRt4TuKvPUBh0OzuGGA50c2pPgzEfjWHwLiIla78
         4YucmTTPg7204q1qN5idGm8t9uTEjNTpklmkkPhnI2Wm29JYZhwtwVi5zGcBtEkRnS3T
         FjiLyN5TF3qIUO30MZP+3mRvWHfjRX707aCcZtzWRm9g7FQ5CiGIOmI4meN2dpUzzjym
         U02uavviTupkZGUk/dPy6Q70eR6p5QCMhOm2b7/ZYGz2zKhzcdmNx+9zmYSjO9SVN03j
         xB+A==
X-Forwarded-Encrypted: i=1; AL+hErGmk/7LwDpMoDNqyWhX8avyhYYxnbfY50eALCim3w7r8kMU2aolMrcyG6LgjaCVxxRsHUrTlvrqBg==@kvack.org
X-Gm-Message-State: APuU4Z/g5OF5mdf+GaakLiCW8hGxx2E2B8BRMkiUL5qedA0Lvl9RUf3h
	C+hfnctO2p7GxXXr5sbhUV1iWvAGbYMyhHUWYBQ8RlYu2TUmuYI7cUL6
X-Gm-Gg: AZFdTZdGMDxwzul75YlvGKseTRiL54l+3X9caqnoUdfkf5I89FqDEjPP/XZSZoCG6Xa
	SFWXOfBt5iu1DUUssthoDdv3m+qhTm3MwjCliKPQpKaDjzLlxQlIukJiba/Gg6afgG6VZR6UjT3
	sR40PxsI9ZKKqzwHctJM4UDVtibkfTU+iQ2cw8HYOclUHKduzMWHxaUp2sPCMyOKvhL5Ibi4pAg
	Bwx7UcQr4DjAaJEmNny82g1o2Nm1z9JPKuaMdrszkoiX+J/EGxswrSRUR+gxYo2hxk8HanS0dsK
	RxUQ35SZs/VRbr2t27wSk4wJl2Hgc/BRPcueZxyQwpOhO/MEglQn2K+SZI6esgLdOCMTBXVPHZp
	G0lCSQzGPdGMq6MsLxGT57zIohRTKVu22/tuNzHN+aDAN2X13XWX1mWjN3LygIuRj9Hj+bTHTkC
	eXHtpJWykGoXHlt/kFs+X38eiHY6uTHDOYRqLvyakpteXIaNzr9RYEv77evUTIVE6sZJwyQlbWe
	lzczU6HKb+2YcWU51+qfcxAFGQl1G4HAMX+hP1RxsJOkdDuCj+mw0twyoKR7THCwTrZWBA7u5FS
	aOATCMwKsYkdqxUoMu8XkEPZN9RRrOrvt6LElgKkWTMn7ovw98Mkqpxz6+ka
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr725990395e9.9.1796205299243;
        Wed, 02 Dec 2026 01:54:59 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:59 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 05/10] mm, oom: thaw tasks sharing the mm with the oom victim
Date: Wed,  2 Dec 2026 10:53:58 +0100
Message-ID: <20261202095450.296675-6-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B7973C000C
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: 1qpebp35zw96wju8bm3uczri3fgsjuk6
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam: Yes
X-HE-Tag: 1796205300-37998
X-HE-Meta: U2FsdGVkX1/eDpyb8A1l37D6IYvmI5Q+QTClR23RtBO8YL8yY0BjIf+QKa6NKIBzO9wbcsAqu255bcWxLf4yOWmuuWgMvclNB5RYxBney/UPRRLaqiMPFYFnzR8RazDxYA95Hmnangiyt0HX4xMYFs4dUhC6LBGUHd3bGe5wkZHVoZ3kvKPONpL2VJZUUVt7sjsaal9U2iZQFQ3K65tH4sGGo9zaLQ8Hd6mgcGYp9i3LqxQwQOY05vgRFvpdUolXcDPZk/n0ZgorF01DcF4/j1MssnUnIDzR8jOrkeWOXLp8SS8kftg5SQdnPn6F+y8WtyY3WkQu9CgZoUFxeAukR6+1+tbCWE0CvmswjCh1/MEQksPup5qQQ8LlcXLsz4LUBPzyK8XD3rTcqL9CsquHwSt5IECwpyp/oxS3GJKZ/HdaXilKdsePvWiXaQjQcfVgwd1kosMSBkb9P4dR/c/vUAY0AqmEvC/N0/2mxHIRUJ0N9tzz8bWWYo5vHw0+OGaH9mmT8qhjtr66Luahzo3tFIIZkW1M3PI21ak+m8YRIE73hurGH8xe3Bet6Wv4ikYPp9mGuHBucsok0HZweMjxrO3nQAERh2Jb02i/DkyzSUA92kpclUjqSqIPXSVePsLgMT6JOUsuRkC7iPqWL/+1WoIFr/E0xDyR+prXWqCzH61HjwFKvJEeZtGIx12P6YdfayOsi1taCDHQE5ciUMk9mZlkYxhrwx+D6ah1vzDdWntjfL5qfaynYFKGSb2Jc/ZKieWKhY2pOZghn1efS0ldpKoH0ro6wbniJVDxalGcbYlxHDgl0pvcjqDDdd1ldy3AIWEMzSodIx96gPvI4XpduuR8NViV6miibmhSuVlFm48d24nBa4zJf09pIT23S237NfdA1gtev3MgzWjhteN7PuX5Lmhc6TKJBOcfp4lraTQ7C0kHykp4kR9O63p6GxzJxAneIgdCVUXMwECx7so
 4rkfpRUu
 Vqc69INeTwUxm0+7byHx6URXAbW9VacsiHT97CdOOYHL4hTlIeJSUeHCopqmfz8XPSAEw8XaypnyklP6GDxqtAAz6rl2VuV+6NodpTGAmtpcAXYZAbh2BD7aNJSSpZ2g7UJLRsBLNGsG7U++e+WfnG+wY2cy3aJ4VavIrDhDdwKQxSFfoCjAG2f7oYAyOLQO1eBQOLdxPistDP01NcTJ5v6SH1GqAjeO2nyZh9crjo7fFF6NLCV59YHFKjRXhnuXOWWLS3bHdaymLG+/aNqMIJZbfFwUALJozELxHIs353xgMIsY2Kpwkr+3jKIX7u0ziMnkgyEkLPS57WxX1hu7yMrFZJ8MVlAM8p1UT/iSCCgwSKGgMgnjBQLCzAHYbbvjlmubYFjk/GLBHU7bFi9QmJ6gwAx0xHs+5SopnGn6qC1gU/XMP1uT/Ae4ucswUU5y+aCWkM1w6YuYIBeuxC62El8TbrigObYsNkNsikznmy432ojNf0FkR7qfAui2yNOhON7InrYP9iczKwyKQcO9y1HHg97DJfihZqSkYXHMukwRpZ46xn2aPmv92Tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

If an OOM victim shares its mm with another process, a global OOM can
panic the kernel if no other process is killable. Otherwise it can
needlessly kill further processes. Both need a victim with much memory
that the OOM reaper cannot free, such as page tables. They can happen if
the other process is frozen by the cgroup v1 freezer.

Thaw tasks that are killed because they are sharing mm with the oom
victim to address that.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/oom_kill.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 7c97f788501d..6dc9424e6a05 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -990,6 +990,7 @@ static void __oom_kill_process(struct task_struct *victim, const char *message)
 		if (unlikely(p->flags & PF_KTHREAD))
 			continue;
 		do_send_sig_info(SIGKILL, SEND_SIG_PRIV, p, PIDTYPE_TGID);
+		thaw_process(p);
 	}
 	rcu_read_unlock();
 
-- 
2.56.1


