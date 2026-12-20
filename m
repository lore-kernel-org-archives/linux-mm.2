Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22457606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4UJ4rww
Received: by kanga.kvack.org (Postfix)
	id C58F56B05C3; Sun, 20 Dec 2026 14:38:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C30A06B05C4; Sun, 20 Dec 2026 14:38:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B46BD6B05C5; Sun, 20 Dec 2026 14:38:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DC66B6B05C3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:38:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 272A9C12AA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:38:05 +0000 (UTC)
X-FDA: 85565372130.13.9ED5339
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	by imf29.hostedemail.com (Postfix) with ESMTP id 36066120014
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:38:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E4UJ4rww;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795483;
	b=MBTDOs/ajoRFp4kGpCxPtxqa890Z2rNssD5FAro5Wx5mz94AGEKlnoG1mWaru5GwjRcKqN
	ZsA4Nh0a/yxHGutJm8cbobKDbY48R6JihHe0Jrnog9wrMCfXnazvNKpS8Sg4oJhxVOrAsJ
	h0rc2usC0LU/R1fKDNeq/tGhcA1z0vk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BgPf7jT7vHlcn0jwknz5MdpVVcvzD2/7JE8vGgAOuOc=;
	b=Ef1SZai38j1BEY8baoWG//+t7FOQLhio/MNYMIikchLJOhX2EEMgIspLqBD9cZesdmCQga
	DgrFtgidHRaLplpAvm7MNDeUbKAvsUAkiwdEKere9mK9Dhre27myuHV4h0DHCOYe28+pms
	YxXBuFwClrXZvarIlDgZ0dpi1B5TJxg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E4UJ4rww;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681e15ad12fso319352d50.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795482; x=1798400282; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BgPf7jT7vHlcn0jwknz5MdpVVcvzD2/7JE8vGgAOuOc=;
        b=E4UJ4rwwcR3cRE/Amgb8Xdft+l5ItLySvXfTUj1p76rLNxxUYCXv93X6COZ8D29cJn
         g506sWBGB7mpy6WyKkQmMHCVTqL3/nx3TuiMEz9G4DywBCqsZshWVQYJn1K0cTo+/Q3Y
         WKBg/j2UJ9zAXWM7WcqgOm9eZVn1D0IvQTsCEi/bJBc3E+w92OGiiAuvsbShfUbbBrQG
         aBm4QlfGPSqTdybwRqs18sa+vDua/ZhwFKdriQke2smsCedlKen9gcwHkK0jEKSSHHNr
         xDcAmHiMd95i/0i875S4I7AA5vmMOlO26+UflndcF7mhE+H5KWQlsfNBu+hmXhYZzgEy
         rYEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795482; x=1798400282;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgPf7jT7vHlcn0jwknz5MdpVVcvzD2/7JE8vGgAOuOc=;
        b=aAg5EzQQEUs5zMHldqoT1Y6yd2vDaDbtIag/DUusj3OkyYlOEDgDvnjVFnJ3xGi6T5
         o4aV7JIkUHfAfG/cNxbk5cBhs8Uw0x842YU03aEJomByHgi/27hMllr3ZV+EI4xW5s0S
         R/7tVHXmn7pP8mQFAwWsXWk/s8VItoB2Ao10AyyAT2VhzJwtGTHrHnaQnGsrAqvZo3NT
         7zkA4jeDrrG46vuK5GqHUoWPSrnBnPgc3BSVnDEZwwZv3wD1o8rN0GAo7GXeOMBRfiub
         0gfRUA0zt5iMSSdP5m3OuKL/59qH5Oj+Qr+tHhrGATIW713X+NOI/A9gCGuVAPPKB17g
         NeqA==
X-Forwarded-Encrypted: i=1; AL+hErFbyMkfylGvxdKt8s7VxeSKdWMek8UqdjMztKXRCjr0J/hlUy6FJQNff8cMKwZqTQGkG4JN5Fuwgw==@kvack.org
X-Gm-Message-State: AB4q+uGFLT2GslqpbDZmCGguGIjalFNx5eCnmfg5xWlTZFw6kkhfqZbG
	gCitjOuYNyErZG54kY30OcI8sdWGEqjlqefeUzTNte/rI5lGafC568M=
X-Gm-Gg: AZFdTZfAdsnqk2v9cua7oqmkoAfKWWnms9RYdzs+70XfFuwuVw85BI9GcKr7fK3mivu
	4Kj13BxoSYnFb8Ghtukc3BLS7vVw2Gy4Zp50kmCT3+cm8CMMuZecVD1XbfCr9kJOwUAeoaTZEf5
	VYeEPZgy25Z0MLb5YscZQrkm6IJSjwbzWyuIx8CLD9cK/cS66ToLsLpWnRf/UEtniepacrsSkQQ
	QL4Wr9+vh3K7jEGQ0yY/nbJ8Whhn/CC4M/aR4M4QvaffuECOmHe5MfGrY88bUw4O8Fn2GaMyKVd
	KiyAX4ChDb8Gd/6uw74gjK+y3Gm+4qN9QiRYHZCnT9L5Ps4+2cYUUm1yIz9CtQaktl9Pns8+kNi
	ltb/neENiCGRuLYgQVF7Y8D10osCqWTEwQgV1rTmuwqhhEhR7cBAZZRKK9sJnB7UKXThR5QauYq
	NpXo1zSlTGMesVQzTa2v212IXAfLkbwnp6UKXjUaqk+e1asx+jUMVvRpwD/GeTCtVC6cJ97EISp
	RWcrdYgc6bz30cswbE96B//W131yJqqPRemVHHwQ9scfcMqjgipqzpo49Yu+FcTc0VFZjSROflm
	Lo1xlWYkVFiDcdVNhrAOarJFtNXy7xYHzUhlx3Muj3L63+ltJzPqo0g9wO4iTKGIQANg2pj9KsI
	c1jm8dHWXWfvWo87gKg==
X-Received: by 2002:a05:690e:168e:b0:680:be1f:ec8b with SMTP id 956f58d0204a3-681d9de1479mr1655114d50.25.1797795482181;
        Sun, 20 Dec 2026 11:38:02 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:38:01 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 9/9] Docs/mm/damon: describe perf sampling in the usage guide
Date: Sun, 20 Dec 2026 11:37:33 -0800
Message-ID: <20261220193733.65292-10-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1jhrxqufu7rtxwzmeuf1ys7gho9hxt7i
X-Rspamd-Queue-Id: 36066120014
X-HE-Tag: 1797795483-420825
X-HE-Meta: U2FsdGVkX1+5nhHjQMKCuVBr0s279yZSn9WOEJzpxvtaexbAB7YP36PL5rBI+y1eOrUTQUVwV9Nf8DTpQA/n+Y+y3T2xh3Zm331ENL/nAeO3gxOohOB53lzb8Vr1FP25ev7ACO/Thy60M7PoKZdxrlfeAYryAQtqVngUDOxKDMi7l8XNHUUJJw6n9gJJrQK7j9f0LnRX23IdUYdQMxHUNEpVJk7BqRFdww0cx2mSOQOF4hZ53zUCgKwjWX+gSWmW+HVw9XdmKF+NveRwwXzM8Nz581OsYqgQDlSUmMeLpCbKwGElHE3zB1o02j4W43rDGEqBgMN6mpEqFxxkhth6Cuinnvfm9mwbo9SLI7oa8flaBS//zzCw4DsGj1Y2RKHz9tHRjGi+Qo1z9CCXu+8amh2SNakojRdLDjiAz3VFL1VB8+KKD/qv/iO7BeicC9YY8Y9AZEjhGERw80G2uohlQGCGfQM3IxOGzMdyuZP7MxPo37RaDu0RPAdRaxvaBSJDfz/8GjHM1kzlkrQsZLQZQflOi9rKLUqh1gE9o5guMdraFnXBNUOOhmklhfcGuUR8Hy3s1WIV3D046UOG+UlnftFv9Cc/VvnoXbyrBVv9YJn3EmbwS7XJh8aIM1epqX7fEY0t4ltjCHV/1htzo/2zY3fxJV9sYiKiiaj0yVs1i9rL6cJXdOtjP5KPN5nL5+sZgO9EFxi15Edtxj/AfjBsBy9eayDMvY5fL9nWsb0aGCQeUHE45KxTTuRLIADPbyzzVUlqQFU7VASoOCzCco3UjQ2Udci+fwmSp3G/EI5yskZh43asDmv8UpCpOp/efg21oSeq54hh+AoskOswAG2n2vUmyKM9pOwbCGC9xAv8ZqD6reYsSmNrjx89epI/NjalQCz9DKD5MTitbSjjDQeM0xHYkhdrMpXvuY2al7F9RUkKjfrUCC8lGYEvANLMX5/LKVOuQqAv5v2NeeGMPZb
 pO3YFDl8
 W9g5oxKJak4Oox9gBn0KMtnvOcKUbU2n9/xo/eXBIAOJbeqpWgbuvG1NqnaqTpiEAZ0SBfk5ihVY43IHbFt9nt0ofkPmj/P+Jqrqyg5SQYyWcA/3eZk4yEDYDoCkaciUKlHabPK/P0DZxDNl3x9Hc3QFjiR7Ct01nqMmWr2G3LVPI344yRGj/ku10+jeYfDcIjB4ae3RLZ6X7OYQv51esynFtIDQzUfQFOAwa0R++tRt+rBATnHipOgygOcs4DF0Vz/QVj6/63wSeXMrbZzSSUhGJHn6W6Rjf4uLuQ6WDkTvnnTWplGXkTWGC0ffhOcxgu8Js3OQE1WrgRw7kW4RweAMnIetmdY6X5OXQgCSUfBCJfeXQqYPJyhlfqF+wNYpY+97j/3d60EfB3Mq+eWUdaTCu4TTZDf/SRHopwGAKvgSKinCTvLas2R+SRS95tC4q3oEiVbS4p3fUIyyU5AMhEcPtNsP2+9+349DY/6m4tVECyvyW/07pf4BjuGf0aBut2KEZ8xNwKbrqBUrKGevoFe+WcYR2QqY5QKfLMfXPVR1hnq40pw3G/VngaynMXICBYOvqqh/L9gdMVUhZ/o2NU7+WteXIHCAtnOPQOTdRcYvqEz37rvM1gGniX76mw+ND5fjU08EgcbK1LommKp7/rSvdAy4wgnFmD/UKYb59yRHZVUPAXuht/klJcLMOVRyjagBn7prXP7Caxt4xIyWxLqTguqcSKLgpgpMJoTqi2EynJ7GnqaJCfGMet6CnEPoCCpJk4oPP30hD/bUYmLwHWv+tCmFHKHBKtdPhiyrJLPahrss=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a Physical address sampling section to
the DAMON usage guide, under report producers.

A minor-fault example shows how to configure
and arm a hw_sample producer. It then shows
how a probe matches only that producer's reports
by setting filter_producer_id to its producer_id.

Setting filter_producer_id to zero matches
reports from all producers of the selected
report type. Setting it to a specific
producer_id matches only that producer. One
filter holds one producer_id, but two matching,
allow filters in one probe match reports from
either producer; separate probes match their
producers independently.

The section also covers device PMUs,
statistics, configuration ordering and
arm-time validation. It explains drain
latency, report timestamps and sample drops.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |   3 +-
 Documentation/admin-guide/mm/damon/usage.rst  | 259 +++++++++++++++++-
 Documentation/mm/damon/design.rst             |   4 +-
 3 files changed, 259 insertions(+), 7 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index c1cb14754860..ccbc90228e64 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -843,7 +843,8 @@ Description:	Perf event attributes staged for an 'hw_sample' report
 		with type hardware (0) or hw_cache (3), config[63:32] is
 		the PMU type ID (see
 		/sys/bus/event_source/devices/<pmu>/type) and config[31:0]
-		is the event ID; PMU type 0 means raw.  Alternatively,
+		is the event encoding (for hw_cache, the
+		cache/op/result encoding); PMU type 0 means raw.  Alternatively,
 		stage the PMU type ID directly in type.  config1 and
 		config2 are passed to perf unchecked.
 
diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 2f519f1f78d1..3258139dc1a9 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -81,7 +81,7 @@ comma (",").
     │ │ │ │ │ │ │ │ │ 0/prep_action
     │ │ │ │ │ │ │ │ │ ...
     │ │ │ │ │ │ │ │ filters/nr_filters
-    │ │ │ │ │ │ │ │ │ 0/type,matching,allow,path,min,max,filter_report_type
+    │ │ │ │ │ │ │ │ │ 0/type,matching,allow,path,min,max,filter_report_type,filter_producer_id
     │ │ │ │ │ │ │ │ │ ...
     │ │ │ │ │ │ │ ...
     │ │ │ │ │ :ref:`targets <sysfs_targets>`/nr_targets
@@ -123,7 +123,9 @@ comma (",").
     │ │ ...
     │ reports/
     │ │ :ref:`producers <damon_usage_sysfs_reports_producers>`/nr_producers
-    │ │ │ 0/report_type,producer_state,addr_start,addr_end
+    │ │ │ 0/report_type,producer_id,producer_state,addr_start,addr_end
+    │ │ │ │ perf_event/type,config,...
+    │ │ │ │ │ stats/submit_ok,no_addr,...
     │ │ │ ...
 
 .. _sysfs_root:
@@ -364,6 +366,26 @@ When the filter ``type`` is ``report_made``, the :ref:`report
 <damon_design_attr_reporting>` type for the filtering should also be specified
 by writing the type name to ``filter_report_type`` file.
 
+``filter_producer_id`` also controls which producers' reports the
+filter matches. Setting it to zero matches reports from all producers
+of the selected report type. Setting it to a specific ``producer_id``
+matches only that producer's reports. Committing a ``report_made``
+filter without setting ``filter_report_type`` fails with ``-EINVAL``
+instead of silently never matching.
+
+The staged ``filter_report_type`` / ``filter_producer_id`` pair is
+not evaluated until the context is committed, so an actor that
+writes both files and then commits (or turns the kdamond on)
+applies the pair together. A commit by another actor between the
+two writes applies the intermediate pair, so coordinate multi-file
+updates with anyone who can commit the context.
+
+One filter holds one ``producer_id``, but two matching, ``allow``
+filters in one probe match reports from either producer. Separate
+probes match their producers independently. A probe records at most
+one hit for a region in each check, even if several reports or
+filters match.
+
 .. _sysfs_targets:
 
 contexts/<N>/targets/
@@ -794,7 +816,7 @@ an integer ``N`` to the file creates the number of directories named ``0`` to
 ``N-1``.  Each number-named directory is for configuring each report producer
 and called "producer directory".
 
-reports/producers/<N>/
+reports/producers/<P>/
 ----------------------
 
 Files below exist in each producer directory.
@@ -808,7 +830,8 @@ the last successfully written input.  Refer to the :ref:`design document
 shows ``on`` or ``off`` if the producer is enabled or disabled, respectively.
 Users can write below keywords for the producer to the file.
 
-- ``on``: Enable the producer.
+- ``on``: Enable the producer. An already enabled ``hw_sample`` producer
+  returns ``-EBUSY``; repeating ``on`` for ``user_report`` succeeds.
 - ``off``: Disable the producer.
 - ``submit``: Generate and submit a new ``user_report`` type report, if
   ``report_type`` is ``user_report``, and the producer is enabled.
@@ -818,7 +841,233 @@ type.  Those set the address range of memory to manually report .  Users can
 set the start and end address of the address range by writing the addresses to
 the files.  Note that it is open-end range (``[addr_start,addr_end)``) and
 therefore the end address is exclusive.  Reading the files shows the last
-successfully written input.
+successfully written input. Reads and writes are serialized with
+submission and can return ``-EBUSY`` on lock contention. The two address
+files are updated separately; users must coordinate multi-file updates with
+submitters to avoid reporting an intermediate range.
+
+Physical address sampling
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+With ``CONFIG_DAMON_PERF_SOURCE``, a producer of type ``hw_sample``
+can supply page ranges to physical-address monitoring probes.
+
+Perf can supply a physical address directly. It can also translate
+a sampled address. Samples without a usable physical address
+increment ``perf_event/stats/no_addr``.
+
+``hw_sample`` names the report type. It does not necessarily mean
+a hardware event. The example below uses a software event.
+
+On a fresh setup, sample every 1009 minor page faults on each
+covered CPU. ``single_instance`` defaults to 0, so this is
+per-CPU mode and the period applies to each CPU's counter.
+Run the example as root with ``set -e`` so a failed write
+stops it: ``/proc/iomem`` addresses are zeroed for other
+users. Set ``ram_end`` first, to the end of the physical
+address range to monitor, for example the end of the last
+System RAM range in ``/proc/iomem`` plus one::
+
+    set -e
+    ram_end=$(awk '/System RAM/ {split($1, a, "-"); end=a[2]} \
+        END {print "0x" end}' /proc/iomem)
+    ram_end=$((ram_end + 1))
+    [ "$ram_end" -gt 1 ] || { echo "run as root"; exit 1; }
+    cd /sys/kernel/mm/damon/admin/reports/producers
+    echo 1 > nr_producers
+    cd 0
+    echo hw_sample > report_type
+    echo software > perf_event/type
+    echo minor-faults > perf_event/config
+    echo 1009 > perf_event/sample_period_events
+    echo on > producer_state
+    producer_id=$(cat producer_id)
+    [ -n "$producer_id" ]
+
+Read ``perf_event/stats/submit_ok`` to count accepted samples.
+Write ``off`` to ``producer_state`` before changing the
+configuration.
+
+A physical-address probe matches these reports through a
+``report_made`` filter. Continuing the fresh setup, create a
+physical-address context with one target region, one probe
+and one filter, point the filter at only this producer's
+reports, and turn the kdamond on. Region addresses are
+physical byte addresses (``addr_unit`` defaults to 1)::
+
+    cd /sys/kernel/mm/damon/admin
+    echo 1 > kdamonds/nr_kdamonds
+    echo 1 > kdamonds/0/contexts/nr_contexts
+    echo paddr > kdamonds/0/contexts/0/operations
+    echo 25000 > kdamonds/0/contexts/0/monitoring_attrs/intervals/sample_us
+    targets=kdamonds/0/contexts/0/targets
+    echo 1 > $targets/nr_targets
+    echo 1 > $targets/0/regions/nr_regions
+    echo 0 > $targets/0/regions/0/start
+    echo $ram_end > $targets/0/regions/0/end
+    probes=kdamonds/0/contexts/0/monitoring_attrs/probes
+    echo 1 > $probes/nr_probes
+    echo 1 > $probes/0/weight
+    echo 1 > $probes/0/filters/nr_filters
+    echo report_made > $probes/0/filters/0/type
+    echo Y > $probes/0/filters/0/matching
+    echo Y > $probes/0/filters/0/allow
+    echo hw_sample > $probes/0/filters/0/filter_report_type
+    echo $producer_id > $probes/0/filters/0/filter_producer_id
+    echo on > kdamonds/0/state
+
+The probe then counts matching regions in its weighted
+hits sum, which schemes can consume through a
+``probe_hits_wsum`` filter. Accepted samples are visible
+in ``reports/producers/0/perf_event/stats/submit_ok``
+and armed perf events in ``.../stats/cpus_armed``. To clean
+up, turn the kdamond and then the producer off::
+
+    echo off > kdamonds/0/state
+    echo off > reports/producers/0/producer_state
+
+Reports from other producers are ignored by that probe; they
+are not dropped from the report queue.
+
+The ``perf_event/type`` file accepts ``software``, ``hardware``,
+``raw``, or a numeric perf event type. Set ``type`` before
+``config``; names are interpreted using the currently staged
+type, changing ``type`` does not reset other fields, and reads
+return supported names or decimal values.
+
+For a device PMU, read its type from
+``/sys/bus/event_source/devices/<pmu>/type``. For software
+events, ``config`` accepts ``page-faults``, ``minor-faults``,
+and ``major-faults``.
+
+Other events take numeric encodings in ``config``, ``config1``,
+and ``config2``. The encodings come from the selected PMU's
+format. Sampling requires an event that supplies an address
+and supports overflow interrupts.
+
+``sample_period_events`` counts occurrences of the selected
+event. Alternatively, set ``freq`` to 1 and ``sample_freq`` to
+the requested frequency in samples per second.
+
+Per-CPU events cover the supported online CPUs. At arm
+time, CPUs rejecting the event with ``-ENOENT``, ``-ENODEV``,
+``-EINVAL`` or ``-EOPNOTSUPP``, including scoped or
+redirected events, are skipped, so coverage can be partial;
+any other error aborts arming. Arming succeeds only if at
+least one CPU accepts the event; otherwise it fails with
+the rejection error. An event is opened when
+a supported CPU comes online and released when it goes
+offline, so coverage follows CPU hotplug without re-arming.
+Reopening uses the credentials of the arming write, so the
+hotplug caller needs no perf permission. If perf policy
+has tightened since arming, a reopen can fail and that CPU
+stays uncovered; ``cpus_armed`` shows the number of
+armed perf events.
+
+Set ``single_instance`` to 1 to open one event on a supported
+CPU for a system-wide PMU. This is not validated: setting it
+for an ordinary per-CPU event covers only that one CPU, as
+``cpus_armed`` shows. Use it only for scoped, system-wide
+events. If that CPU goes offline, the event follows
+perf/PMU migration where the PMU supports it.
+Where it does not, sampling stops and no event is reopened
+when a CPU comes online. The producer stays armed with
+``cpus_armed`` reading 0, so check that statistic and
+disarm and re-arm the producer to restore sampling.
+
+Writing ``nr_producers`` recreates every producer directory,
+including when growing the count. Staged configuration is
+discarded and recreated directories get new ``producer_id``
+values. The write returns ``-EBUSY`` while a hardware sample
+producer is armed, so disarm producers before resizing. If
+directory creation fails after the old directories are
+removed, all producer directories are removed and
+nr_producers reads 0. Retry the write to
+recreate them.
+
+Arming requires a period of at least 1000 and less than
+2^63, or ``freq=1`` with a nonzero ``sample_freq`` no greater
+than ``/proc/sys/kernel/perf_event_max_sample_rate``. Boolean
+fields accept 0 or 1 at arm time and ``precise_ip`` 0 through
+3; PMU and perf restrictions also fail at arm time. Arming
+errors include ``-EINVAL`` for an invalid combination,
+``-EPERM``/``-EACCES`` for perf permission, ``-ENOENT`` for an
+unknown or filter-rejected PMU, ``-ENODEV``,
+``-EOPNOTSUPP`` for an unsupported PMU
+(including software non-fault, trace, AUX and breakpoint
+events) or
+disabled ``CONFIG_DAMON_PERF_SOURCE``, ``-ENOMEM``, ``-EBUSY``
+for an already enabled producer or exclusive event, and other
+perf/PMU errors passed through unchanged. The ABI document
+lists which errors skip a CPU and which abort arming.
+
+Staging writes reject unknown names, values outside the field
+width, and writes while the producer is on; lock contention
+returns ``-EBUSY``. All staged fields default to zero, except
+``type`` zero reads back as ``hardware``. Config names use the
+type staged at read time as well as write time.
+``wakeup_events`` is passed to perf, with zero becoming
+one. It can affect PMU behavior, but does not set the drain
+cadence described below.
+
+Statistics describe the current armed instance: disarming
+discards them, reads while off return zero, and cumulative
+counts and high-water marks restart for each arm.
+
+Samples reach probes through per-CPU rings and delayed
+drain work:
+
+- Overflow handlers queue addresses in 4096-entry per-CPU
+  rings.
+- Drain work submits them to the report queue, rescheduled
+  20 ms after each drain.
+- Report timestamps use drain time, not access time.
+
+Probe matching follows submission time:
+
+- A ``report_made`` filter matches for about one sample
+  interval after submission.
+- Checks before drain miss the sample; later checks in
+  the window can count it.
+- The window is jiffies-quantized, so one batch can match
+  consecutive checks.
+
+Interval changes also affect probe scoring:
+
+- Changing ``sample_us`` rescales ``probe_hits_wsum``
+  approximately.
+- Intervals tuning does not use probe hits, so it can
+  move ``sample_us`` independently.
+
+The rings and the report queue drop samples independently:
+
+- A full per-CPU ring increments ``ring_dropped``. A nested
+  overflow while the ring writer is busy does the same.
+- A report that loses the report queue lock increments
+  ``submit_busy`` and is discarded.
+- The 1000-entry report queue overwrites its oldest
+  reports. At high sample rates, a report can therefore be
+  evicted before any probe reads it. No statistic counts
+  queue evictions; ``submit_ok`` counts submissions, not
+  reports still present when a probe checks.
+
+Drain batches submit in CPU order, so when a batch
+exceeds the queue size, the earliest CPUs' reports are
+overwritten first; a busy producer can likewise evict
+another producer's reports. Each ring alone can hold
+4095 addresses, over four times the queue size, so one
+busy CPU can evict every other CPU's reports. A report
+is evicted once 1000 newer reports are submitted, while
+a probe check can lag its submission by up to about one
+``sample_us`` window. Compare ``submit_ok`` with probe
+hits before treating missing matches as missing
+accesses.
+
+Other counters are ``submit_inval`` for other submission
+errors and ``no_addr`` for samples without a usable physical
+address. ``ring_hwm_max`` is the peak ring occupancy, at most 4095.
+``cpus_armed`` counts attached events in inactive or
+active state.
 
 .. _tracepoint:
 
diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index cce27576ecc7..ba46e3a4dda7 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -384,7 +384,9 @@ supported filter types.  Currently below filter types are supported.
   of a given size range.
 - ``active``: Same as that for DAMOS filters.
 - ``report_made``: Matches if a :ref:`report <damon_design_attr_reporting>` for
-  the memory is made in last sampling interval.
+  the memory is made in last sampling interval.  Only physical address
+  operations evaluate this filter; the sysfs interface rejects committing
+  it under other operations with ``-EINVAL``.
 
 If such probes are registered, DAMON executes the probes for each region's
 sampling memory when it does the access :ref:`sampling

