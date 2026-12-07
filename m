Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 294F6606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:08:15 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5371C6B05B0; Mon,  7 Dec 2026 09:08:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50F956B05B5; Mon,  7 Dec 2026 09:08:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44B916B05B7; Mon,  7 Dec 2026 09:08:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 259766B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:08:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E894809D6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:08:12 +0000 (UTC)
X-FDA: 85517366424.15.9D65A71
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf20.hostedemail.com (Postfix) with ESMTP id B04911C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:08:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=none;
	spf=pass (imf20.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796652490;
	b=2dJzB0y6/5sZ4PZuJWKOzHnG+I8FvZbSmKJNII9wEext95/TTUD3U+N+mmPDdDmcThL9o0
	JK3nHf19PnKyONsIRmkA1HXmPsW02pRecIplrkodZGQ3Xcp+NVeR3khdr0zEkkPdtmduwU
	yetEntyt6Qm+0BVdluGXGQt+MlL2PaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796652490;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rjLTQxyQSkm4JEeDHJkbzQD870pfCix9RZXuVQpJLpw=;
	b=MqMAha6C9mFZzOhKX8fCrFtfZbHSs2AcOUUJLnGikpRSQsHx4T3gTF6EgOFOgfpb1sjwZw
	LwpiK8yfebh3+MJ7mq3A+XOlfBgWjVAO8EIxG91ITPVvv3gfov72H9MaHuqvQlfrlCQrBu
	LZT4d69hrWc1QPpiy3572Ktlp8+JLcY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=none;
	spf=pass (imf20.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso3001593f8f.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:08:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652489; x=1797257289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rjLTQxyQSkm4JEeDHJkbzQD870pfCix9RZXuVQpJLpw=;
        b=y7hP+NrF2OAcvCADLLWy4FXr9PIOzHt7XcIYyX0GMmNbTzd2ltdQLKXMtvydbN3Vv3
         4saGn1TXU5SES3k69SageHu4dxAENk3/2cFWRQRWo19YBrrd5gsyXwxmQnBrPUeQaTcZ
         oHp95YouZ5UTHrBsba3A+fjXGQ7U5HiAk3Kxm/GCJDrbKu/KpGMznWVPz2AGs640+A+V
         Ndhnnuk8M/ZBqgSGNfBPG8X4ADjggF4Ngz5y1dEIONdgrxIQqGnXemgXdPBQehGAXpHr
         MZy0NS999MP0omuNz4HjbKRqpGqOWz/t1Ud/TzEaiJUEjPQ695J5di6FCZ+bNNf0sJB5
         m2Ag==
X-Gm-Message-State: APuU4Z/1vFBlPSPtXiLNn5gRmhMpv0fqzPAZXWYS8TfZFKcdAWcsU5I6
	UK2xvI4rA2pg37/qmyPyh2bGoYJUhO3mj7pLSBsjisOpxjPtJaLzFixB
X-Gm-Gg: AZFdTZchqMzWcmKbVG+3Sg8NLau8PB8SuMpQmsLftnNDAANLxDB1hPDI688RRYythrX
	LXbc/rgtecbynQMb5BriNcsvgLwhpWbjRQMwBZ12T9hYai3s3W33/FVMf7whRFV2kdtU81uXAII
	uMS6kgas9VFstyJ4HJhFlHo4kCU0iBoUtiErIGfi9SwGykJN8uTzqMmMfQ1RJ2xSSvepulxN2GP
	FI/c0AIVVqx3zaIHsKkmVJTYOpEN4lUoD2pj9uwffdD1f08g3Phl5bP9cjGCz2dKBkCglwmWcmY
	c4j027goRzr6MsaF/juFd/x+VWMZYeCcFtCSBipAr87q8/RH7QylMMo4WZKvUfBQw51eEyTBSZV
	+aS98/mzBq5HmIeRU3EdlGPkfd7VuxHfEpXqNRssFZD+I/f7iJmQAmdK4HdLTvoGV8sQAsKfIWp
	YdnyGdV6xRoDYR3ukarAKUOJtiO5r2m4BHc8OTV2vYobCO5P65orn4CAjHaMfmgJVZ5Teb9BshV
	p4Jg24bZuZgwzM+wVEc1+uXdrAw+K2x+GR/grZG37J66SkqhGqe0LSKrds9LewTEET2Fivzd+yV
	zI8DQP53Y65/EWf4XiT62VgP9sJ4OYI8TMZnYxA=
X-Received: by 2002:a05:600c:34c8:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bbeb895c31mr238994025e9.9.1796652489273;
        Mon, 07 Dec 2026 06:08:09 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1714d53sm144329265e9.1.2026.12.07.06.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:08:08 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>
Cc: <linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH] mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Mon,  7 Dec 2026 15:07:55 +0100
Message-ID: <20261207140755.25489-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axElxOlX-36DW-nn@tiehlicka>
References: <axElxOlX-36DW-nn@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Rspamd-Queue-Id: B04911C0008
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: ni9qe7nhq6jfgrxqk6rb83fb7efstd7b
X-Rspam: Yes
X-HE-Tag: 1796652490-998327
X-HE-Meta: U2FsdGVkX1/i83mLCbpj5NILZrlOJQKYjxEE10CUvCgU6Rk68ZhT6YBmlmR2ergktBfOZWdBdwJqPB313Pa80MCOmIho6AmsDP7MR1xzQ0+OhL2atlpDMsRvVv4fe+J6P5WNIal5LMXHESD1Y12K9W4Pe6OfJouBypqs+0QzWYM+uziuoDyEsfgsR5rNDDVLrvLb1UGY7YCkJWD2UA1Izs2q0rRPwXMMfc0qLw+hzWBf9kkl0cFslkzLJr1oLea7Fw1wAj2R6VZNRhqtBong15tT9SGZkF4X+WOKSmoi/lng5830FmT02he8VYq77rKgnkQpF2PFQmOjTHyPpgzc6RR1SjSBOc0TAQ/zlGVmkn8hkE8J10J2D6n6dWpD3guAGqvTqtBkwZwLCOZel/RZaHq+tWe74dPF8TJDlUblVzJGk+3oeAgLi+3UvEga+fLhgURHbNNKHSCFxmUkRy0S4a5emMQpchFdZuLGrhvvD1GBIwZePKlp58f8BMTXto65LQyVN25lz29/+smYlV20ThWQimCn3AjUH6DEOD9kR+z784DKQIkTWutfPG/OAoVRcZrreaWQfVkW4o4wfJ/EwbLWlSFbyxrNPKK+MF5QGJeDEbiT5R8FInTEtPSt3A364tAqr5xlX5KbvqyG47tOxEbbuTWCL8xFWbzz+TPffYgcI8RPpVRgrsePYjwp55d5K41elB0etDXclMQWm3/2RWRt2fyaYlTEgkKecQ0ih5PMWUC0D8M4CbKKsuIFxl4gDJgHTPN70I32hsB1Gf57fgn7VVP+yCR3Mx+pK1oTVl11nLYwlDDeuHBNLoTaF8fVOxsPMVh86TXtw2GB5QXqSmBXY79+LnaA7sWlMggbCRtZt3rK6m6oddMwbsMDOrtXHQDntIICkw7r32DM0ED+W5qns5FLa01HazoWlSE1vl3YggG1k892o0awiDL4pzT9kybEBzeHJ1JD3T0epNO
 gPST3arG
 hxic3o4uHrNi+V73Fx3JjEKs7kLBe49Irgt+AfTXDjerUIX+XooQs5baIJrwAbInZpfmpzVwLDdlJ69wW7Mrq1JLiVK4VLuAYyN0i37OSJX/uWUZQmQlCU0Tho3gn69Cd1f56RxngrB7DQqjGPYKoLroTZQyr/oTWp7qVZThvay+OC5a7daO+9E6db0/PYsJt6HCoFM3rZyOdWmxiDfZHSlhR3tRVOSN/1S3DB18OZg5GI5QWTZY4n85ZZd7ia2Nj4B/bATjMvn5NHG4aMj9FKcDG8bO6EV/a/FjvwnC1Vay2XzR2kXlKQiVKg2wNqA481eZ8E2QSd52KPoPZG9HF237SHZeCMXf7PQQvZahBivCDs6mVGkd09mNlZczflUwHBoPvHrjm8yAo2F75wZITC9pQ3GX9TIUlQAHQXe132u18vMOYUxCwHubl6agLstuWv5WwrFSESZXfYjxuJC0792jTwMQSBO6AvcFjybscshxMIxfGlrOt+ahOHFObqnJlNhHV0fZP7x5KZDP8JSgUvf4ELO+9nb7Wvyy3d448hc5zjJD5URrxdRtgwhSDAxMtgSp8SZcHsW+RkScejV0bm9BpxWQIwMPChaHyxJz3RmCQslEAaqBKv8O78w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
tree. PRs will then be routed through David's mm tree.

This is effective since 7.4 release cycle concludes.

Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9b112419e48b..87fd8c40cad4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
 R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 S:	Maintained
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
-- 
2.56.1


