Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C714606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRTsHdmY
Received: by kanga.kvack.org (Postfix)
	id 391E86B05B0; Wed,  9 Dec 2026 13:35:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 368886B05B1; Wed,  9 Dec 2026 13:35:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27E5A6B05D3; Wed,  9 Dec 2026 13:35:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA166B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:35:41 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0044B1C3B44
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:35:40 +0000 (UTC)
X-FDA: 85525298040.09.9E65D60
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf09.hostedemail.com (Postfix) with ESMTP id 32DCF140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:35:39 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BRTsHdmY;
	spf=pass (imf09.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841339;
	b=M4S9s1lecrO2obx+W/EJfPe5JFTeFj5uMAttZbPhHqmLZB/OTrHbW1b1a0tW3ah7W0RDVq
	MSYHB58cU4JJHxF8yUcKc9PhOIOoj5vDPsUCNtPwhKG3HfP1/hD/L+jiLgncFBa70fBiZL
	KjelNV5z6oZ0llKWkoeXZ8RN+wXshIM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
	b=PwgxVC/3gg+7q7BeeiWiXNblQRd01Ztyr26iaV4ftm7Gj2LSZ+jcxcCQGbz+j4dX7nYBTm
	jXs7WFjEHFQNvx3RU7n0CicYWjhAVEKx57/wCCyA+gwTaou3Mec0VB5tHbXhH0EAXCUWDB
	qDCBRB3kjPz/kP9GhaD0+dpRxivhud0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BRTsHdmY;
	spf=pass (imf09.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so1947018eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841338; x=1797446138; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
        b=BRTsHdmY50mpjtWqRv1NZHQKjfdqj+1hPUEsVUxECtAievxsvozGEvwoYfwnxGgERv
         g3aWtVwfQnwvNPxMRv7sEFCCAGviAWfHeuhf0p6b77VyzcR7lpQdnUp0xwGQub/GuVqD
         dBTUPsNpJB9ZnpEf8nhrKAsLo/1VA+ZjqqlHw3KHXMGVvWVpCO+ZUBW5EwS2PAnBhqgJ
         ncrUoEsZwTioo2G8Jui8nYuyngVsKJ/+98dpe+IIChkrvqbu0+fOi0PqW0Li26quZv+v
         EYZLL3FdxAx1O0+gVCgS4inBYRBLHPMhqa632mQPTB/TWy2Vk5YeP89HE7OpJyfcHDM0
         Yrgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841338; x=1797446138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
        b=mMA8aLQ+JHO77h5w+cKF3LhRwHxr7dalRxu9DiYjMwjjtxFN4hJl+FM2+TCgcdtrKy
         8dtI6oTkrfK7+COK+OUHNkVK+TdWblfEc2KczvG1Gaoud/Hjwn86mNsivJVnRW1vqHmb
         oAG3T/jXUlHBcpvZJ2BvOT0qTx8PX3IkS9vcCkunRwfIJQX89XnwBai8ryUvnY42z+iH
         w1sYyoHueozfLq1Wf4wr8TFAxfrDxiDft/DyeKKKgrYuXqzr7jhF+ym5FrTPmyNFgotD
         cAZBHBt1EcvlndTLrpBoSzH0eZjHhVU2G6GBcI2FCZL4E4frnmynBDW0VtQ8dDa3EiaY
         lxTQ==
X-Forwarded-Encrypted: i=1; AL+hErEOre9I+n3jIWb8YcnL79pODnoOQONoIew2hoj+OIXftKSN2BFGhR4aH1orJi02d/ygQA6KZSFJNw==@kvack.org
X-Gm-Message-State: AB4q+uFYiUANAh2GDnMDe5jhSGnzTQ1SwAEkh24edm0ey72/7LZp8eC6
	wmJtv2M8ssLhuwSBEIxNyXhoRD6GPvCWKXjj+dHxNJEp8O3n7uyYwwy3
X-Gm-Gg: AZFdTZdNRWPNMSEBDQnk31kTe3A/KOZaHDoZSmqmm7GfNdDxxPWjPaWuWK3tOq6Qi8J
	2raCBTUYI4WHICGEv+1U7+QKtWBkex9EKo3weW+PNgClmMzOJ1gxZ8Dv65pRKpUj3l/d46bZ03e
	MCrxUVjr2WKSpOUshz9J+6e91pCgrL0nyUnwpm0SE8xQgkMVeaoT0HX7NDjNhyGrwZaWzbF5p8A
	CdKPFPATkhqKvn0oucU6NJoAz3Ucpik2UrFQm0GRKlrpKPkreWRO6Viq29zEMlVZRcwJtvZ2uWi
	fJ+4NHEwX276bCxcb/YJNeGDK5DIot3Q4mfcGvgbSRMvR9Nt8n8iDB8Qp5a9P/5GGxCwyolOYSq
	8+Yxws/6Wkv8WeHBpNaTRjAvSawfO8ngTUbUKXvZSvYOF9mxSdOf81B+uLLq56z/87q6kfF8eAy
	GIbIa9d+QMdEGOKK25LGd0ZglE7MX1JlYPXsvPlECs9SP1egjo1iRMTcN3wAc27t0NlldW6+Ocu
	KB+kQKCRuNkHoffXpaPcYiGWdDldeYO1cAYoeW5lcmgXD+eINRO7lMDtCXxP8VKwYQQf+7u57ke
	ufN+6ZRRRTZ+QHmH50x09ORU0gETid9zU0xgAeL8JCw8
X-Received: by 2002:a05:7301:fa18:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-389cbf4f57dmr694077eec.8.1796841337794;
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm11302471eec.12.2026.12.09.10.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Dmitry Rokosov <ddrokosov@salutedevices.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] samples/cgroup: fix iterating over inotify events
Date: Wed,  9 Dec 2026 11:35:08 -0700
Message-ID: <20261209183508.704693-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ak6d5o8xcnoits93aat9tupuiwaaa3s4
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 32DCF140003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796841339-947696
X-HE-Meta: U2FsdGVkX19v8YoTPqV6PwlZYU44fa5+u12QgtzQiirE/+kNxxGEOUgosnv7Xpq7FW4b+mkgNUc4evFZVPhANFzedmTRP5/4bCCoSI1RVqW1hSIqyn/fv5l4LYEyMU0Rn7DYM0h3sZvtofHD4F5yi11Bd5nQjZ3hRSwOcRAyYXCVQn3JL94OdPWuA3eCSMuXnvC/Ph71V1UrHDzZ+c0sxXCWWPt8T1iGVWz3RNKuArH1/604d8pQdrUbFQDGwML8p5sRb82jqIU1sLNUznaVTUXh0kRQ6nkbEMX1CqPWFYmGHogVDBzBTem7OiFlv2z0bhP9YIlh2shMYvbeWCRpsSq51nE+USeLBC1ntnoYbs2PzYgTKeVd5f4MgBKUj6M3H10eVAhAoydQrB5Vav6irDcfNhaNq/C79oaU+36xPxKe4Z3+tizfPta8JmcxEFF7Y8qM1fvPf75Ny7BjwbBqqvsa163yOt5X/JO9wYwkxS1Tnf0DSXEzz5zvWHHm2DSZEQAXZ4+1cC0X8bN7Az3AFK7MuBc/gOhytWWOzmYUS4jKTpiwKrPZjndoBwRiyjycxbWFGAbeyLejLXGpisVSTo5ziUD+jpzwcT4/swlYR6xY4gl/50lFHVv2ZEq9yZiOROHvzyekE/PeYuwzcTOwPMBUYxdhqtyXRmkyRgN2O6SUhqTVCytE8Wcl+FDd9+j7nF9NLMdfei2MPkIIJUr8YfkzO9BqX5OM8h/8hkGRsseYZHoncA0H+YdAw3fyRIxgH0qVMzF6Y9SkaoQSjBzwDqqJNyAIhG0skW/HjFyc3I0ugo7tgQAr4E+Ov5KZ3e8unjCPVzwm8Kr6D9tjz8QKV675dy6U3Zfi6jc6XTee/EgQVvRBJv2McIqSPpzhb+NlzevueKnNTxROEpUSOiAGOULdziT4ec92cFhoZxgKN3YPUaQ847o1JSSDwnTP1nk8QZffXkjxSLQyZu4eFp4
 UJ4zZ2bx
 yQsASkb+oP6qNb9up1joJSWfi1QiWgnHfMz6jsb5yalg50ows23UTK/915WX0JVe/V31n6yGAsMUKn0RWXvfrB19oHY75oTfs5KMmBjU7h+mH74AWeObsYa6+efwWWExc6SkMM0ApUmh1kmleEPzuyykDV4bFNJhDpnzw4TZvgiFyVjE6vdojEZWMcL/jAaaLpnpq9zcnM8qWsd+MGDzSmWF4YwQbGiC8E0+gW7i9H7UYRryZRFxASh6WHlVR946UisrvDqWQkKOAok3uATB5wRmM4IYExchPZQvhQGgJwtXKQLle0dCkWJPg5M1UrrJHRXxxpBHTs2H4fcLtJJjMnU+51NRgmt3qb1QbFlnV62LQiqlLf0mnjY9cXndtvKwlfBTxaFs5eCejIPRthbRJHmCQube3Ma1k/4T8RRWQEQqKn4E0FW5ZsBcxkYubaESJK2W3SAtNcVGR6G+BH6yF8VN6Ofb/3zZ1OtANdDWDBUQaN12RViure15BzajRiOslZyv25gqG2p00GjEZa54RXYo4S9JnrNog33OS33nMZo6j38J6Ee4xs5xQK219aPHYj+iFLAiy4EiLA+8oSBSGMom4dItghpbL9gswvzFUTuwgYIa5z+P1Kq+ZW69bmzXZKy4G0yrsz/EE31qfw1FcftEM4sU7VZGKhTW7MM7l1baf0PpOzfccMn5sA3sPYHbaOTQH3D+W9KAohdtkpZDxhAgRaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

monitor_events() walks the events returned by read() on the inotify file
descriptor with:

	event = INOTIFY_EVENT_NEXT(event, length);

INOTIFY_EVENT_NEXT() decrements length by the size of the current event,
but evaluates to (event)++, i.e., to the address of the current event,
which is then assigned back to event. So event never advances: the first
event is processed once for every event in the buffer, and the other
events are never processed. Moreover, incrementing the pointer skips the
struct inotify_event, but not the name that follows it, if any.

The listener watches a single file for IN_MODIFY, and inotify merges an
event with the last queued event if they are identical, so read() only
returns several events if an IN_MODIFY is followed by IN_IGNORED,
IN_UNMOUNT or IN_Q_OVERFLOW. For example, if memory.events gets modified
and then the cgroup gets removed before the listener reads the events,
it reads IN_MODIFY and IN_IGNORED, but it processes IN_MODIFY twice
(failing to open memory.events of the removed cgroup each time) and
never reports the IN_IGNORED event.

Make INOTIFY_EVENT_NEXT() evaluate to the address of the next event,
which follows the name of the current event.

Fixes: becf65296035 ("samples/cgroup: introduce memcg memory.events listener")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-931fcb88-b5ed-442e-a32b-f2bdfd007822
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---
Tested on x86_64 (virtme-ng guest running mm-hotfixes-unstable): the
listener is stopped while an OOM kill in the watched cgroup modifies
memory.events, and the cgroup gets removed, so that after SIGCONT it
reads IN_MODIFY and IN_IGNORED at once. Without this patch, it processes
IN_MODIFY twice; with it, it processes IN_MODIFY once and then reports
the IN_IGNORED event ("No IN_MODIFY event, skip it"). Likewise, with
fs.inotify.max_queued_events=1 and two OOM kills, it reads IN_MODIFY and
IN_Q_OVERFLOW: without this patch, it processes IN_MODIFY twice; with
it, it reports the changed counters once and then the overflow event
("Unknown inotify event -1, should be 1"). A user space test that walks
a buffer of events with and without names using the macros from this
file visits each event once with this patch, and the first one eight
times without it. The patch applies to mainline as well.

This patch was prepared with the help of an AI coding assistant (Claude
Code), which also wrote the reproducer and the test.

 samples/cgroup/memcg_event_listener.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/samples/cgroup/memcg_event_listener.c b/samples/cgroup/memcg_event_listener.c
index 41425edbd88a..a74ad2d1f549 100644
--- a/samples/cgroup/memcg_event_listener.c
+++ b/samples/cgroup/memcg_event_listener.c
@@ -23,7 +23,7 @@
 
 #define INOTIFY_EVENT_NEXT(event, length) ({         \
 	(length) -= sizeof(*(event)) + (event)->len; \
-	(event)++;                                   \
+	(void *)((event) + 1) + (event)->len;        \
 })
 
 #define INOTIFY_EVENT_OK(event, length) ((length) >= (ssize_t)sizeof(*(event)))

base-commit: e5c9999bfe5331f468ac88b01dc7519575b46d05
-- 
2.43.0


