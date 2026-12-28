Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EB18606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 17:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTWUhiRg
Received: by kanga.kvack.org (Postfix)
	id 8E4066B00EF; Mon, 28 Dec 2026 12:56:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 894926B05B0; Mon, 28 Dec 2026 12:56:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7848F6B05B2; Mon, 28 Dec 2026 12:56:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 447E96B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:56:05 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 80098A8315
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:56:04 +0000 (UTC)
X-FDA: 85594145448.04.8525CA5
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by imf10.hostedemail.com (Postfix) with ESMTP id D8351C0009
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:56:02 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hTWUhiRg;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3saIyawsKCCIPIMJAFKCWCPEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--rkolchmeyer.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3saIyawsKCCIPIMJAFKCWCPEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--rkolchmeyer.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798480563;
	b=b5M1wazE9OlpBAgYT4NXF8f9FiExQ2dcGZhJhzaiZKFuqu9OUnshjtl4JMYSqfhd2nxubj
	z7krkoMb2uGGZDHyA62jEmmyqi2GL2mfzlVOf/S0IW+RL9GJzoBSdZ4d8mHS5Fwz/YCFnP
	jtrdhDzhOEJ7js6AMhya0hsmgV2QPJQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798480563;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
	b=3ACS+8jsJkKaOlud7atMZwg9RuflSOCeIRa5MiusVH+SOjzymfR7MYHahgVjEqM+53ny44
	21LTWqlTMAAnf6gwwohszb3R7iE345+5XDzEhlg8HS7E/3Yu2vWQ7rhqFm8oduT3Rh0uiA
	onPr8gJsu3TtCpxO2FyM+ajWKEx0ClM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hTWUhiRg;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3saIyawsKCCIPIMJAFKCWCPEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--rkolchmeyer.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3saIyawsKCCIPIMJAFKCWCPEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--rkolchmeyer.bounces.google.com
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c68ac7feddso16241538c88.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 09:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798480562; x=1799085362; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
        b=hTWUhiRgh949ZD/x2nkaRBm+xcSm8RcUtxns4Pp6I8fGg1jJAwvn8pzvKxbLIxDqYN
         fB2O0294UwFdGMP7AHZbDl84QSyXVqMyGbMtI9l+fUVKbsRiOYKr3FiPnaIrxPDY7Gvm
         PcM1UZujbtRyW8jUN5VjYALxf48fS07ej5VKNK32xIkuCcWGgrq+h1Wy5nz64eMxLTxf
         bmDRc4VJEoLlDkKlik2BexMV5SDnW4kukQGz0ItqzAjoEtPwfgJfx7cFAgellBt15s9G
         /d3CaPDi4+iRdBO6Ulj3SFZ0wuGntF9BrJMCZ+gOuToBnUo9ghMKTg0p6YMwgmOujXvV
         beog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480562; x=1799085362;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
        b=b8y2rQVY700+1+rcs6nUiJnz797EQIuQBR1Ky/+10lj5eGGGAihS+1smwHPa/04OX0
         AyY9DlAUiVtPrWQbPbgyh8FOUkY59kMTTGtYTmldZLBENiLz6NV12e4MPJkCkxb5P76D
         J94C6A0N6AYFF6EzoRTGS7RIGsxMY1furZpmxWYa28pKqUxE0TayYqhCuE8OdJVIPfLt
         q97kwIYoCNujYF2P9NoiBFdy0nWFM2VJ+1b4dmqtpQCcwbh44IhfSq/aPnjlv+T1W1i0
         Ve/fqKz1EjS8aEE4HxYHPE98ExSaxBD6MjuBDWm9Ag1UnnW1HA46NroNveWk5A/qbU7v
         itFw==
X-Gm-Message-State: AB4q+uE4PagIgtbXu8X8QqJZ4lzyvPZaBkd80i1imsOGjHkdIJCeqiLg
	fWidZl/p84zNbA5icAX3bsg11S5zj6ohna7Z36ecgt1s+Hqwo7vbDnlaUANjRvmjurLcYNDvr46
	ovJY5kuNkHIUKnfPeLlehXPEzXNwZQRFjHvf1hnI4Pkoz7HrtWCe02stpjNhp8xZyZkfw+q7ORY
	j/Y6DnYUb14IcLrNbx7iTK14gWUmnBxx4bbldDATNGX4BEnZim2oeYlLKg
X-Received: from dlbqw4-n1.prod.google.com ([2002:a05:701a:8144:10b0:1b6:208d:e939])
 (user=rkolchmeyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:29c:10b0:1b7:8073:c168 with SMTP id a92af1059eb24-1c9b6883c87mr19429317c88.6.1798480561107;
 Mon, 28 Dec 2026 09:56:01 -0800 (PST)
Date: Mon, 28 Dec 2026 09:54:40 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228175443.1531068-1-rkolchmeyer@google.com>
Subject: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
From: Robert Kolchmeyer <rkolchmeyer@google.com>
To: linux-mm@kvack.org, cgroups@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	regressions@lists.linux.dev, Robert Kolchmeyer <rkolchmeyer@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 9kzm3npoti4z76jp94f7rwr78hc8fm5s
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D8351C0009
X-HE-Tag: 1798480562-292865
X-HE-Meta: U2FsdGVkX1+ysuKMlxL/8+hgU6TtRjFkOoBJ5iZ1Ly7F1Ko7F+KMwT/TO4fg32KTseNisTNP9p2lGD6VIjmXbcxnYWRLGWxUf//WMQ0KnYYqQGNcmgIT3/d5sWCjASzFb1H1Jq45YzMR4p28VkeapYbUWsLCJdtky0qqevQBafRae6GqNoylLQ+vwToqiuxnAlYQLy770QXom1W6Y6OGeoiA5jLLXl1rv5XNXFWg8T1KAyIrMKhBTCvpEeh0aiWJJTZtWUD7AFcTGoieNSyHOn1f2cuWRgvmjBq8Az49lqLja7lEO4qbFhc+muDVPF1nRebjbB+uWScE1782LtNIoomW11pRdBqb/pbyIrsdlwK35+ycGZD8PwG/dSY9pZubygH8m0XYDRTDGgBk7VAIAAqZMCRgG9kXcoLBb3QskE5LVbLBSiZdcHoqt4AJVkW/LcdVIefXUVQ18lBLNjnd+9nuU+xaqegj3eE/4OqsjAPdckgHza5qt+KVFOFp2lWse/pMGMHIeUB57CKW9/tay924TkHkHxbEWc8Z+bwRScbjEpWDgja41yvWJJg3oOcXCLrwgvYXwF4BAkx0aKMqlMmwwB/KPAku+CFbjdBxrpmI64q9+o4mOpRDnJ1DY8B3eVc0y7AsiTu1fDfUxU48+9OX5+Pxwp4T9Udq+KH91K8gufVYEPPirV8Vglin3gerP/Nr3gnRAjDf45lGEYYR6GCkbVsMB2HIf6TWglCerAdk3VZ6c0rDGoROPMeLd1I+462aexlfpQx+pUS3AXt6+zP2TxdMY0hxxWjU2Sf2JwZ7CKI//HxJMxNH13LjlrBEefUTE3C9tnOPaFyFmbIuomqhoLxuG9IZNpiyUk89+5NO3vlTYENRNcPlgpbXNn9aAULR4XDScqOjDV7rRdf/ctpbHsn1HGhM1rW9jDFGWFIZr+kitsGh90+rFdhgzBpOK2RpyEYet6sM0k13daz
 SvnJMYCV
 +yKYwqEQhaHXJcPdcCAGPXOGbZq8U2W7tSsBp/j15GE4QFJiDSY9w7DPqFCg9kfxY0MNSp2VQvhhaEEV6Ar+4GXQom3GqLhY/DpG50kdn5z3D437MZhPIPoXG5Mzw2+PKDpNT8ey743aSlaIbPtq3Ab2wAkrvKuPUnCB2BlwGoouMlEDO1qEob2TiY6ZQ/S9SszDLQhHHMFOegvqdI3l5BgQmLxss65BHgjtM8i011UoxLHUjku9JzCrcXNpAbRtI7JqttJcydSEo2HkcjmoOSkSm3pT30BGb7vTtM7sCCHB6HzNIOy8bDxC5uEmPy18YdDupic+rhgwTNQ+75w+d2IjuhY7hdTW8VU+DJr6Q5mYWPkf/ZUAkPUsDQ8lUabYMLaMtHfDOWiFiSy570iwfYyyUIIkTbN1ui0ja6rgM6yUkVs6nyPQx350mcXSiI2wXqoa2l+l9m7+WNB+qaGGIiaXnsTh5Fijtm5ZkMp5xwDPgYeHz6ShuadIqHXX2Ixekx+4NUtzS8oqsfj+7vHxnXeSRhXZ+BSlHEUQdDTLtLuucehbai/0HAM38kaJXebEeOZJfNNB7P9QtAjRHSS0lwfwpvNX7nlNLmTQBLD6jZgMHkdskbbpYxExvOYoLkEVAWpw/BQP0yo6jd8lSbhe/2U03iV/iW81HxjFj7tXWY/xopjNlZh/KM7BtVb5ZHsiV3Pwt3wJFDu5BMSnzJpyim/sK3Q1JZznFQcnwjwqpAKJeJAey1ciZdI2PEZRczUiYBcgYuMLgSpFv/eEQFy5f9Ag9VjDPmJSqFxt7XQYJAvQEC5JEkjsxGkZuJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
multi-memcg percpu charge cache").

Environment & workload
----------------------
- High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
- Standard Kubernetes containers under cgroup v2 with small memory limits

Before / after observations (6.12 vs. 6.18)
-------------------------------------------
1. Higher memory.current without a matching change in memory.stat:
   On identical hardware and workloads, system containers reported a mean
   memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
   memory.stat remained unchanged.

2. OOM kills on small-limit containers:
   - In production, a container with memory.max=50M was OOM-killed on ~96% of
     nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
   - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
     container with memory.max=50M was OOM-killed while actual memory usage
     was ~29 MiB.

Reproducer
----------
On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
memory.stat stays near actual usage.

Workaround
----------
Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
behavior) eliminated the production OOM kills and brought memory.current
reporting back in line with 6.12. We're currently carrying this change in our
kernels to avoid this regression.

Happy to provide any additional details if helpful.

Thanks,
Robert

#regzbot introduced: f735eebe55f8

