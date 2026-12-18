Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C615A606A339
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=pps05102023 header.b=O2EH9ZO/;
	dkim=pass (2048-bit key) header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=google header.b=8Y5V3bOh
Received: by kanga.kvack.org (Postfix)
	id 84A5D6B0639; Fri, 18 Dec 2026 17:09:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 821776B063A; Fri, 18 Dec 2026 17:09:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7111F6B063B; Fri, 18 Dec 2026 17:09:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3DF986B0639
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:05 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B416F409D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:09:04 +0000 (UTC)
X-FDA: 85558495008.26.DB70903
Received: from mx0a-0072dd01.pphosted.com (mx0a-0072dd01.pphosted.com [148.163.148.122])
	by imf28.hostedemail.com (Postfix) with ESMTP id 659D2C000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:09:02 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=coreweave.com header.s=pps05102023 header.b="O2EH9ZO/";
	dkim=pass header.d=coreweave.com header.s=google header.b=8Y5V3bOh;
	dmarc=pass (policy=quarantine) header.from=coreweave.com;
	spf=pass (imf28.hostedemail.com: domain of vdubeyko@coreweave.com designates 148.163.148.122 as permitted sender) smtp.mailfrom=vdubeyko@coreweave.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797631742;
	b=inwc9KmE+3gypg0WqId2SjYb1kfDze8WLR4wfsVBI4/qbSYpqI7+9cH9q5BhYKHmhuOoWM
	8gpIA9sGlgPBYEy0jEwUGBHg5uqTQbg+NP3XDbYbwfQFKDnFBJt2uvcHuYx4z94BsCGrU3
	/efWtW2Qli42V0YVe2mizAQvYkyMFSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797631742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
	b=Px6wRQPgUAYpsjqsq2kKVaGehFAnjzpFSdhAeVcrlWAcdJytW9tu0feNVf1Ffezh0CDCI7
	42C7pEWg0GqwO62XbEBW2Wx4LFcuq8tM4RxiyFih03NIrvuxIaU3FgfSmq6vvjxvH+R/98
	qDinCQIUmnYyg6RBXjIYfUUqzskBKU4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=coreweave.com header.s=pps05102023 header.b="O2EH9ZO/";
	dkim=pass header.d=coreweave.com header.s=google header.b=8Y5V3bOh;
	dmarc=pass (policy=quarantine) header.from=coreweave.com;
	spf=pass (imf28.hostedemail.com: domain of vdubeyko@coreweave.com designates 148.163.148.122 as permitted sender) smtp.mailfrom=vdubeyko@coreweave.com
Received: from pps.filterd (m0355329.ppops.net [127.0.0.1])
	by mx0a-0072dd01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BILiXk32589283
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreweave.com;
	 h=cc:content-transfer-encoding:date:from:message-id
	:mime-version:subject:to; s=pps05102023; bh=UWaLr5drneSoUu69lTJX
	WUz3p6BS/Nppmz7rjOFP+9k=; b=O2EH9ZO/kaZWwOElACUoHZYJv1fg4mqXPDWk
	RCnuVrRxEVMd9jVHTuTMhliT9hgQwyuipgHqt5hZMEWBzEmdpVsI/7ZlJWoA2ZWv
	9F/G6i8QOrs9JBp2CM+g2SuGH3nIolASVMS9dwTjw62D8xsjYQl2u5R2LPnrbNIx
	aw2Bi+xDE7gZx9lLWoRpqCvpRgRQfGieXYRApCubU+ZpFGCi6IKJP3UGYCpmkm81
	8PtHXUEyDd+iVqr0EubvXHTPmDq+N5tmB1mWjRoA0CoA0eoLQW8Lt8oSu9hsACa7
	SpQr0fo7yzKgjG6Y279pGOp7Qqlj1V+cD+WLovNG+s1bQbetBQ==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0072dd01.pphosted.com (PPS) with ESMTPS id 4jnah5187u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:00 -0500 (EST)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-68039e1fcceso1567488d50.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=coreweave.com; s=google; t=1797631740; x=1798236540; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
        b=8Y5V3bOhLZafaXoxiZcU/bg2U3CkH8OYX2QIO5dok4b7jDBc1KGD9I3cEm7843GVGX
         a0Y0neawwje1pSBDXcj7tYdKw5SRwi22e/3Y2YLwUHx9FUTBqmwFnTxGGkCjiCF9lEK9
         uxB7YCeUWyh4MicIvsSvxH4fQXzasz3bn1e+QFQVP8eJk3qpVLWKXm7Uy4XpoawxGv0T
         k2kp1j59FjwxMRxSok13av5NNv5tXRbZJj6LS1cj35ERbg5DhPqETXaMFwkTGAODaXHz
         11r9S8WbS85qbvDer7100rOrGhv/wLMXc8MRGFl5i3C2bAbWxYuExffxTYmDipkWlLpS
         zi9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631740; x=1798236540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
        b=nDdqiwFJHzTqJsiQ5MqISJdLe3v+LIuuG9Mmcb0uz67rn/yV/aeN2Lp/otU6bu2Eoz
         HabWbwUcKZm768MqsLol0fXNcrMB7kYI+DjzMRAUdVt+TbrwLB8koAw3l5wxhPqd9zDl
         hdLCaWp3F642StpYBafw0dvHlpNtiz8Fvo6YCU4fWJcbBph/nFuEr1+bVt4orySJiDQ5
         keAttiEkHP2hTSMdJR9GTSNPRItIbS6ZczU7zH11p5TnRmoahzwaoGVcUsG5pe8czfQr
         6w37cXFeMvTf4+uzpjp5/FPTSWQ055saGw+0ee79C+Q+vuJENcfAj5B6KP7qrW965d/9
         hVsQ==
X-Gm-Message-State: AB4q+uHyETaZD5QlnR/rXDGt8fUOqn7Dm4fNeUyEtsCnoTS2GpH91Nv/
	R4hBLN5kf+nUdqkk3SMqp04BOJ4S2Bffb5d7jBstkcIZ/qe9TWbOxCxxWE5MmBSirD3HBiwokq+
	IltKMcyJrkltJ9EvSag14ZuSs4PvtjJ4yFXdvH1Q/AWjy5uJegafPxA==
X-Gm-Gg: AZFdTZf/6OEKHgS12MdquTNWrrCrs8y8KwYbAueiIIuJSz+6zO0ZOs57sXBwY05V00f
	MoUgQYAmHXDRuARchQ/+Qfj/fmX0MdtuDRXsCazKaug1ePL6XthUX2eBwBLwvaGfT27fAVCJ89M
	F20I4fDHw4apLom+wdDpQ86TTmeFHcH5QicOlmHZ+6uz/mdt3XLyVhXko7scsS8m59M4cxZZygT
	zp8Buuv1I2UlEZFqNCNeu9j1OZUWU3suvLdg8lEYhfJys8W7CHzIH7tqoSBW5W760YQQlVYtzQq
	t7X7PHAQeKsWxZs7WKe+SHvzKX+yHK7xttV3kJnmtOso4GTOzWXL2TIIrs3MucpQqB/QpVMQ6uN
	uormL0svb3Pjv4xE7zWoGYZ9tHJdVVEIluQZwO6KJ3BCVKjjKx4oHT9tQaeLb2RBmickVbiXl9L
	NHwAK8PTpqF1p3ZbxC+V8vTfxsJp36u1Dt1ZGs
X-Received: by 2002:a05:690e:812:10b0:680:3b00:ba99 with SMTP id 956f58d0204a3-681d2a4edafmr332454d50.48.1797631739998;
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
X-Received: by 2002:a05:690e:812:10b0:680:3b00:ba99 with SMTP id 956f58d0204a3-681d2a4edafmr332436d50.48.1797631739429;
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
Received: from CW-HWDT69VRF6-L.attlocal.net ([2600:1700:6476:1430:140f:67a3:2863:def3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953823bfsm4959490d50.13.2026.12.18.14.08.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
From: Viacheslav Dubeyko <vdubeyko@coreweave.com>
To: cgroups@vger.kernel.org
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-kernel@vger.kernel.org, slava@dubeyko.com,
        sdimitropoulos@coreweave.com, bly@coreweave.com,
        Viacheslav Dubeyko <vdubeyko@coreweave.com>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Muchun Song <muchun.song@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Matthew Wilcox (Oracle)" <willy@infradead.org>,
        Jan Kara <jack@suse.cz>
Subject: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
Date: Fri, 18 Dec 2026 14:08:42 -0800
Message-ID: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Hp3jiETS c=1 sm=1 tr=0 ts=6b25aefc cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=l-fz8MELSNkA:10 a=VkNPw1HP01LnGYTKEx00:22 a=ahbaqjHlhroLXWnmo6YI:22
 a=IaAOgUANRG-zq2CM20li:22 a=59x7OiLhAAAA:8 a=ufHFDILaAAAA:8 a=VwQbUJbxAAAA:8
 a=Z4Rwk6OoAAAA:8 a=JfrnYn6hAAAA:8 a=37rDS-QxAAAA:8 a=TY8PyRA50TKpnKXcblYA:9
 a=nd2WpGr1bMy9NW-iytEl:22 a=r0nIxo0k5eNsyZar2h_5:22 a=ZmIg1sZ3JBWsdXgziEIF:22
 a=HkZW87K1Qel5hWWM3VKY:22 a=1CNFftbPRP8L7MoqJWF3:22 a=k1Nq6YrhK2t884LQW06G:22
X-Proofpoint-GUID: FpUrM4jLRPggCd-8hR9ZAJnJkOpJm-F1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX0R5kpqW5Yq0E
 9x/f1MObMp36IwXZV2YqAxBziEgDvCaRgxUtAdrfeGbd9UBtxTedx2MHudiFR0mjFxTbGpEK9QT
 7M+4afRf8gWkmbsMDel+0SDwVWTcRy+22lya4Xil3XGR3OkUSJWjfq+ATY6ZJ+2vAYXS0YGrt/f
 SRYGCa58ZJPM9plNZNpiG5Mf3uhuDBj9me9vtcEVtVSRLmkQy3C91zyIVgjAMk66pz2P3WAb0m6
 8XxRG210RVDkQ9kc26gn9wVdSKpCNgDc9lI8Tps2wF5weL+9FW6tM6T1R+D0RYmgMSG1TaTGf/B
 L/Cki5h3Bd6oipDkEGhJykytsHtJqi1NFWHfwNV4v/2ans5gzsCKTvjhZotX2+i92YGay3fvuSn
 RVfGfoBof608vI5bvxICJUrvBjLGyl/Dm2nHK6jZkv+bj3vhuzOwqCACPO1Bx7U2EgYLrq8ImkQ
 RVU7ij7wVQEQCB9WRFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX+rBR688STHPh
 lTGTaO6TzcIAXeW6FzQxT+hoh05HORPdXFTfwKhgcvLWLA2zJ4R4Ao6DRC/BuRLWPjYB0X4nFkE
 J2T3el0hZPcZ+9ZC6PlurUbFiDEpxSxcLWAz7kgyto9vbIWwQwQA
X-Proofpoint-ORIG-GUID: FpUrM4jLRPggCd-8hR9ZAJnJkOpJm-F1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 33zp4eahdrzrij5igmxhgegeckprpsrk
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 659D2C000B
X-HE-Tag: 1797631742-430657
X-HE-Meta: U2FsdGVkX1+7TaOHzTm1sA476jRXmpUgLe9quof6iEVavRnF8S+8/V9KUcHhFdlckW1ybi9k61C5o4/vtbrasiWwxiC/YicQMdI6FHKhrE1oFRogrFgfDRPt2l9SS9fuIEGTkUm0UL9C0Sy719zV40PpmB++zeRRMGEiJ1EQwaxKB3ZpxQ3H+SLKGAHj5WqKuajxAEa4INpoBWYvu51U9+5IO6FRQkCb3/JYZLC/syLpwdKcI8S8lS00ghoI3zdbw+UNZvGnlhRqzYublwU+lWGUygmLcHDBZkogXZYdATRpOVacRAFF1X/Ig6wJbLUJ84ifztYEo+eQQXNuWbrOvMbYsDxwgDoY3hTg9MVo2gaf+MLrIAHmmYWyyeaipUsYbIwBLMQpn+UDAYTG2E80JkE8puRIRy/iRVMjwvEs0NQTPojmQZg7MmETr6GCVIKt+nmSNqRGB4ZSFfg0Zkic2f0oCFCe7LhemPJzzA1582NDaXrrq9yHD1ROsiol8Gx1wfDylqia3TNMQZJij/D7KUfzUeKmaGRZs7CF8QTS2bTq5s5k5rp1rc2moaJCoNiW77QpFSmp9YXe+ULw+4PVHW9ikJrdvq9hWuWtjUsOa3D1H40qhWghwg5ytUQ5Et+grUsNQNCXK99M+mZYqgNhF4j34BEg0/+SAjdrPMDklBaLJUGRuTFNzCXgKiQ5GQkeHvuzA3k87ZBXdc+K4z3xzkuN1ac74DZz3Yzri7TDoemZBWoOtD1XtoRyUeCCZIow/6g79xIVSmMFLAAgQrfp7PcWOhu7jIOmsvlFQbbhE/KyDIecRolO9grfyO3bmnIWq8pKigwwopRhUlfmsk1qyOHIdLmbRQY005yYw/ZG/wYNnNRrKLvydpPmTBFTF7W/cV76tCceL/56kHJJFug3WLGnXHPfYXWtcNIx6VfnB3cWSrawTMvO9jfaL74UWDk6Dw323mr0sE8LFYdmSDl
 kUi5gUAN
 Q4TsAJGOCjZi6xR2U8At0/BX92nM0+cpua7Amzo8u7FdAFHUOh58Yoii9ih0WU5QPFtyD3JKMWEaVpL5phKFEOXREewpWA1wzAlWSJdhzJd3yZeXCfrXEQ7TOzzOlaGb7AZ6pnE7ScStKnbmObK9092EBomVKWnqWp8Lu4kbopkA+tRlgQHef6+hp8Eub3MaNVE1ZQxMl3AOD7YzTAi+FQBrb/zFzceK5hlSNqGtFBDMuDLR4sj9oX3JA+nrpdxIXZ2Bbc30WgWwAccMg70ms2d4UM8KexSIHoKzTe8P5DHxviMCQjtZtEr6ZRhLPP2xixpT/1/8t4Prir6lLAVpxGKI30XgGpn/pZonyhOxhpBFzOl5Ar1XG/IAtHqKcy85jZuI/E1atUYfskRqHS8FMxXVRDrfwAIckILF4WhQm/soU3vwU0jhr7Dl7LCBKH3hmZRcN8GW0JmI4r3ejgh9BmnVlQAfLCi8+FgsL1ZCKSanvyb7FI9YougtVs2D1r60HEVoDHUod8csmfjbjL2pzm7eHwAQLa1dzk3zbRYzuhpScPMlc2i+vS051G4RWkNmtqywsgyhPKEvx1mS4OSMPp4IjZkGupliIHOV1S+UCN3Pb6eeOFrLyfHYXAukknmr5ZH5WPbGuekwiiPjk6UOIY90ufb3duZvGK3CGwtkDj0dg4aoy5z5Zu53gXUuO0paEFIgUHPsGNfZyYFCwEUvoMD2gu9fvDxTi5koTWGeDw5rb7Wp+k1g3qkzQJZdw5WNDfhxnI492nfICqDqoS4YWLpTSHSUTBQzDbhY0c29EIzSOPkh1qJKLV3XW9Iinmn3+z1AgCm8s3bCoPQxECdXWwAOJ/45wRm0xvVKVBM2CmPmPSJBJ3SvANHq9cA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
writeback counts as of the last periodic rstat flush:
mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
which runs every two seconds, is a full period late. That commit
accepted that "the dirty throttling might be decided on stale memcg
stats".

The stale stats can stall a writer for up to two seconds. A task
dirtying pages quickly in a memcg overshoots the memcg domain's limit,
because it runs free on the old counts. If the periodic flush lands at
that peak, the domain reads above its hard limit until the next flush,
even after writeback has cleaned the pages. task_ratelimit is then zero,
and the task sleeps max_pause at a time, making almost no progress.

Reproducer: an 8-CPU, 16 GiB VM, XFS on a brd RAM disk, and a 512 MiB
memcg (cgroup writeback in effect):

  systemd-run --wait -p MemoryMax=512M -p MemorySwapMax=0 \
    fio --name=w --filename=/mnt/xfs/f --size=2g --rw=write --bs=1m \
        --ioengine=psync --end_fsync=1

1 run in 20 drops from about 11 GB/s to 0.94 GB/s. During the stall the
balance_dirty_pages tracepoint shows the memcg domain (cgroup_ino set,
limit=25544 pages) with dirty frozen at 117956 pages for two seconds,
while wb_dirty is 0 to 37 pages. The task pauses about 230 times, with
task_ratelimit=0 and pause=4.

Before the first sleep on the memcg domain in a balance_dirty_pages()
call, flush the memcg's stats and evaluate the limits again. The free
run and the short-pause paths, which are what that commit made cheap,
keep the ratelimited read. mem_cgroup_flush_stats() also skips the
flush unless enough updates are pending, so a task that really is over
its memcg's limit pays at most one cheap flush per call before sleeping.

Results with the reproducer above. In 20 single-writer runs, before
the fix one run stalled for two seconds (0.94 GB/s); the others ran at
8.2-11.9 GB/s. After it, no run stalls. Three still pause once for
200 ms (5.1-5.5 GB/s), where the freshly flushed stats show the memcg
really over its limit; the others ran at 9.5-13.5 GB/s.

Eight writers doing 4 KiB random writes to the same 2 GiB file for 15
seconds (fio --rw=randwrite --bs=4k --numjobs=8 --end_fsync=1), 5 runs,
median [min-max]:

  before  237K [214K-284K] IOPS
  after   363K [350K-390K] IOPS

Flushing whenever the memcg domain was over its free run ceiling, before
deciding whether to sleep, also removed the stalls. But it cost about 4%
in the single-writer case, so the flush is limited to the sleeping path.

Fixes: d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from mem_cgroup_wb_stats")
Signed-off-by: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: cgroups@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-fsdevel@vger.kernel.org
---
 include/linux/memcontrol.h |  5 +++++
 mm/memcontrol.c            | 13 +++++++++++++
 mm/page-writeback.c        | 15 +++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 69e1bcc67c58..6dc5177bfeba 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1620,6 +1620,7 @@ struct wb_domain *mem_cgroup_wb_domain(struct bdi_writeback *wb);
 void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
 			 unsigned long *pheadroom, unsigned long *pdirty,
 			 unsigned long *pwriteback);
+void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb);
 
 void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 					     struct bdi_writeback *wb);
@@ -1659,6 +1660,10 @@ static inline void mem_cgroup_wb_stats(struct bdi_writeback *wb,
 {
 }
 
+static inline void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
+{
+}
+
 static inline void mem_cgroup_track_foreign_dirty(struct folio *folio,
 						  struct bdi_writeback *wb)
 {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..b91ac32fafc9 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3917,6 +3917,19 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
 	}
 }
 
+/**
+ * mem_cgroup_wb_flush_stats - bring @wb's memcg stats up to date
+ * @wb: bdi_writeback in question
+ *
+ * mem_cgroup_wb_stats() reads stats that only the periodic flusher keeps
+ * fresh, so they may lag by up to two flush periods. Flush them before a
+ * decision that should not rest on stale numbers.
+ */
+void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
+{
+	mem_cgroup_flush_stats(mem_cgroup_from_css(wb->memcg_css));
+}
+
 /*
  * Foreign dirty flushing
  *
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..0b9fa2ed911c 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -1809,6 +1809,7 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
 	unsigned long dirty_ratelimit;
 	struct backing_dev_info *bdi = wb->bdi;
 	bool strictlimit = bdi->capabilities & BDI_CAP_STRICTLIMIT;
+	bool memcg_flushed = false;
 	unsigned long start_time = jiffies;
 	int ret = 0;
 
@@ -1948,6 +1949,20 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
 		}
 
 pause:
+		/*
+		 * The memcg stats come from a ratelimited flush and can be
+		 * two flush periods old. Pages that writeback cleaned long
+		 * ago may still count as dirty and pause the task at a zero
+		 * ratelimit until the next periodic flush. Before the first
+		 * sleep on the memcg domain, flush and look again; the task is
+		 * about to sleep anyway.
+		 */
+		if (sdtc == mdtc && !memcg_flushed) {
+			mem_cgroup_wb_flush_stats(wb);
+			memcg_flushed = true;
+			continue;
+		}
+
 		trace_balance_dirty_pages(wb,
 					  sdtc,
 					  dirty_ratelimit,
-- 
2.55.0


