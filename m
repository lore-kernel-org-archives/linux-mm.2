Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88A4B606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 19:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=BmkP9OFX
Received: by kanga.kvack.org (Postfix)
	id 935936B00EF; Sun, 13 Dec 2026 14:27:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E5C86B05B1; Sun, 13 Dec 2026 14:27:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AD2C6B05B2; Sun, 13 Dec 2026 14:27:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0736F6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:26:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 748CD40187
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:26:59 +0000 (UTC)
X-FDA: 85539942558.01.5A1DE1E
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8016180002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:26:56 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=BmkP9OFX;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797190016;
	b=PdJMJCQFNHO8jkGnoltxsJFml/6AAv0MamkSTesfi9epmT5cuTCcw6ER866TvusaPpqDLD
	+xD2kainH5AWD+dhGlDTPPwb9ZCXvf6lB6Q/lrChnig8kqO7mSggBQgBCCR1G3v4u0qMVs
	fKhpWlaNd6Su2NdBBqVQY+xARqSctkk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797190016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
	b=V07kGEj0p9rVJ7OfiCQUnvtmKtvyh3uVb+RPtVduym9yP7sAC1T3Pt2z7gvaaAc/zNP7qY
	leoUIsTogPrEGSguQCCyiow0fbRNFwsRiOXgM1T2h2TG2Tb6yl1GAy8dyTsButI5qntI4u
	OWtZ6q6Nt4dxCOlOvUi4hGIkJ1VBMP8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=BmkP9OFX;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22435205e9.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797190015; x=1797794815; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
        b=BmkP9OFXwNZoNzynhhKd1f01I1qJIny801FlKMD6+ePcp5Hj/eE8VcxUG/wtUPhG+O
         iZfAkiHOvNeREuthcDEYo+ulfyVyPTgK3N1NCVZ6OyWE3ncPKzdNgj7VQVmPMPZnLGh4
         wPu4rSEreESfmuhxkh2RFAnv/07dfgP0jBiWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190015; x=1797794815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
        b=fpfSb1sJBsYCyv5JVO71IeLpyHwpXxTXXnox5f5cvxXpoNFrrr+V33AGl1bT/Ax9hX
         DISIU7N586mlr+ito5HhnVlT9xFT9HA8O6ofBJWsTbW7P+MWuOEw2Ag2jW2jab9IQH9T
         PkcwK7LAm8IBWPz8u9Bx4APKlpxCmwcxBXmu8iwADHZFOx34DjZpvVq2fru76IbSk0j0
         v56Iozq8amJRDE1aHJ3/5ZtBdAQ4wdODqf0pe88mOyacz8csh3B2OImpOgjlUHhLHrkL
         F+OqPrXisOJosoaPhL1M9OCMVOeW84fSnbqqOyXbmR87JLF6yPHeN4MJfRHBcAWNlz5N
         iMCg==
X-Forwarded-Encrypted: i=1; AL+hErFt1Dja5yiTpDXXwUlItqvrl80B5XFkVf6G1RsbrR9U8OLBjXvv/bCT/ybsJ/ISsS+BjTemQMmxUQ==@kvack.org
X-Gm-Message-State: APuU4Z8mByXdv6PoBlXti7YA/gJEG07pybPlVq+zYVgtW8CJjfzW1KLX
	fSSr7hR7weoofnYp4LVF6xggXYrn1iq41VxkR1jm3zAgBdtoYSO5xRqcDaVn28z+hzs=
X-Gm-Gg: AZFdTZfTADM85qCpn1aJyc4o1Qx17Gn7ArTxbDp9cJTr2n6QNRM1l2GuAjjF7eCrPDe
	sdLQAbOGGtUYqy1A9AhL8eeFTgW/bN/j0GPfzI1M1d1VTKiDFislY+ilzAKW5CxTyfczx9zeUVf
	8XUmm9X1PPmGLMxbU5hrxAiIAFiJvKbp7cGdAgDwqTz8eVbkGR39ZzhTtg9RBT86duMdcRe3+8n
	5NUcs1M38aXOXBSvgc/N8eua79UrP+jvabnGzRTQ8dUIUiuE4Fuvfrm9nhYVt2MBUQnA/8nWMTA
	oPTnRXIgxeGdGbKZvd6XCrOBttZUU3dbQjpI0wGpbLqy0VMfxmkNfHeN65itXkLtwS20CyeFPRD
	lWFGOqb22cxDzhWPw12CypEgYVCP4czDR2mpA5hJUI/yZUDVyQoSfYgQROdUN5zwq2FXJQIk9ZI
	G3oGWsJwQFUc/PRTrGcWSAEW/KYMMH6UxlNOOLkZTu6kx2F5a0qMAy1aR2blXnjjBemC7A7US7/
	KxY5draDlI90dzV63+44NhRQplF14SJNnSR0l752MrPNQoatmKP+JHZ1pLEKFKArnKdUgLoZHpL
	wfC12MOr+fPOndfRWcl9lGFuX6b4PT4JsISiINDpIAX0eSQprND5e6cGk4r0F4xZFxyZV8NxcFg
	slI6YtstHGH/xnlFRlys9u2QbVEmMzu0oPw1WVrotuEhzogQ7w9ms2y6MzkPsQFh7jHBhCWPL9X
	b2VFIC1QFVPG4Mct3x9U9FtphEQD5/CgHpXNgBLT9KIH23ARKPdhCYpwQ=
X-Received: by 2002:a05:600c:4e45:b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc3689f47dmr76036305e9.26.1797190014858;
        Sun, 13 Dec 2026 11:26:54 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm291227205e9.8.2026.12.13.11.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:26:54 -0800 (PST)
Date: Sun, 13 Dec 2026 20:26:52 +0100
Message-ID: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a data
 race
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Muchun Song <muchun.song@linux.dev>,
    "Harry Yoo (Meta)" <harry@kernel.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Tejun Heo <tj@kernel.org>,
    Michal Koutný <mkoutny@suse.com>,
    Hui Zhu <hui.zhu@linux.dev>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 8016180002
X-Rspamd-Server: rspam03
X-Stat-Signature: zbwmwzg1qudn9cjun4m1dkkhcjeizz1i
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797190016-142446
X-HE-Meta: U2FsdGVkX1927aCzaLd2/MjsZYQecDNhvu+RsqukrIk44JfFrP6iVZDRn5QhX3Nq0tX3727v++j3TwGijyvGYG9kdag2WzuKI9ex6cPdY8AECsa0R7Pj/DATNL0XYAxg1El3770Ud280Pyx/GAE+W9ZbxtIr7G5Z6WSrhLzsKSLgQ5OEKanSVDC36DhGaZcv2TIsCxrrM/bVuhQPUlXBzKSUqoQAnZtdLJQhaser4Mr1KMrWcm0s01tYw6seBBWL1Ly/DS6Lvz6R8lnzPILgTJ8SaZIJPAej0Uer6orJR3RkE3V6PZOwP7xEE3ypX0TBao/ZQvktra5NQ45QYBH7LfwVicTSgFz0S7sLxkYM+pSedsxLt6NOGwNT/xxi82T80Un1LQXgaOkgKUi6SvuwfpPDI/rOBuN6msF1k+5a9x8RamTtFT77hbRdQbI6tLMtqfc1wa2+U6TP0fgPogNl1j3cVtvE8tsAev+VBkoqExj+i1o5RvaOmJufYss4tGfk01NgPMydO6MuvnIm5YdVooi9YGZK66U4SBdDd+o/hntdv8HSYOONRIETteqNUlcnxlwIEg9NYvScVLMnuTtKysdEPrIEliLS2iP45PkJQOAdJLR4U9Abm9oXpVqUH7qY72Bqpm9r7VbIeFcql3ScGICIM5pVVclm9OEBdqUrn/Jx17OF+Y6ecmtg4rn2b5+g6NTN+FiMRjLEhTWxydnA57HNw2RxyWmXDr83yVTle1YFPgGOthrVB+Qq9YEjUPTcaFiPB/1+50vpGxampqtGUdhvGR9X6SaWVdA5oS4pVGLWRKLzjGn18NCZETsgByoVYG5TMKRJvk16wYlrVgCBvuxHb+HQl2c+RRNnNCSH6js8nfpRQnoR2PJjIUeZfpJn4to0aUST8mmnlhKY+Xe5tz7s1uM/ip4XjvvsvFJimGU+O4G1nXu4mlfDOzu0ud7d4K1bu2n2TtLB9RtHA8r
 rW6eeGsN
 z/aT5EIiiWWBOQCbCTorI7UNwpdAwT2DMIXJfrTMB8q8DHTCyU7qFAmUN/J3OD7ACRNBbgbWbpOyl5AJg9chKbTdUllT+5xxaWsjCRoyQsLadqVtSu5nPaTF1BedA7vU8VWTQLcDJFX8fctHtTmkL/cmHF8/+kSCaQtRB2vynrvMR0Ir+NM9paLz5/xZLltDsgtwh3rEGAPJPiPXOmrxIj/AvzkLsty8g7l6NbPu5DqJc3pAv7rlPyUYydyaTnzhlKmOgYy1Y9gJHTEzjCpQtv1ODjMAyTVvgmEQpqcxlhdRs/aalEDnVxlOxWfMSARjr5lWLba5GcarCfn1rd9QVIO1obonuyFcEvaHPA77fI27vNcXeS6ZK+gkA7cfM8E146BVgUjtAAG4kT5HSoTu+mh1E3aphkAYMJX36ucJA26N+M/J+YjikdmCZwj+4o4O8XT23hEvlDLNDrDXmxJH0PJhL0qPtjr00yOTIEXmVH7R4+JZLw/2V3reZ+JBb/O6l8qV8qGjjvP66INB5qb/29W5Y5nUiZyssI9fEHo7d0XCS0e+nALpfEJvD8hCUWrLhNGixI/OYZwFGEgT55mnF5XZtPkBDxFK+CjpkE45FRQ9V67+OyJ4vdu3hTD5w0TgqfYm1lKXEwoqG3hc8w1upQdMOgs5nHNcMCLF1V78BZUsxF7mKTF4CtVQRGFo+Wje8U2wbO5AgpsszXJay7JGaPam75wnakgewfVUMPVzw7iviq24=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While working on another patch series I found that freeing memory
charged to a memcg while it goes offline can

    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0

    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
     css_killed_work_fn+0x76/0x320
     process_one_work+0x59c/0xc50

    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
     mod_memcg_state.part.0+0x66/0x460
     uncharge_batch+0x17d/0x2d0
     __mem_cgroup_uncharge+0x64/0x90
     __folio_put+0x12f/0x220
     anon_pipe_put_page+0x15e/0x170
     anon_pipe_read+0x2b6/0x6c0

    value changed: 0x00000012 -> 0x00000014

get_non_dying_memcg_start() and __lruvec_get_live() check it under
rcu_read_lock(), and CSS_DYING is set at least a grace period before the
memcg is reparented, so that doesn't matter.

Other callers only use it to stop retrying a limit write, reclaim, etc
once the cgroup is being removed so it doesn't matter.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memcontrol.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 968789451035..e58506977552 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
 
 static inline bool memcg_is_dying(struct mem_cgroup *memcg)
 {
-	return memcg ? css_is_dying(&memcg->css) : false;
+	/* lockless, callers must be able to cope with seeing CSS_DYING late */
+	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
 }
 
 static inline void mem_cgroup_protection(const struct mem_cgroup *root,

base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
-- 
2.56.1


