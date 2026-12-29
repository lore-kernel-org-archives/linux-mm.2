Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E977E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=flvCJFPP
Received: by kanga.kvack.org (Postfix)
	id B497E6B05B2; Tue, 29 Dec 2026 01:01:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFA026B05B3; Tue, 29 Dec 2026 01:01:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A37496B05B4; Tue, 29 Dec 2026 01:01:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 852AC6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:01:38 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CD29A1208C2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:01:16 +0000 (UTC)
X-FDA: 85595972952.28.6EEC1D8
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1C7F5140008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:01:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=flvCJFPP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3qUwzawgKCHAfWSbhXSgUccUZS.QcaZWbil-aaYjOQY.cfU@flex--rientjes.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3qUwzawgKCHAfWSbhXSgUccUZS.QcaZWbil-aaYjOQY.cfU@flex--rientjes.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798524075;
	b=3Sc4eBBaU+LaYDBaz+PIy4VJyc1g+pSU34XD5i1GZ8GUMfJk20oikDqgWWFD43CL59QIj1
	kqVC74ymGYFH0b+ev9Alhi93MenY6Y72eJWrSv9+xuWA93DC1nH1EOFOqo0JLBh2HsTZ2H
	1JwxeP95XfO8hfRTDt2Dos9maWtwp4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798524075;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=/+H+1MLGEc4MUEpxxBIOMdkJZTxAYIgS+YzQnYadOhw=;
	b=sw9h1NaF7rJeSHYiDDdWkhpag+nJ9ATpf3ZqTku6Cd2gKrh+sMGU+5E9A5zfpDikSHK6/X
	5MMuOB6LoAEiCsyxnLBZJjBgcpjlgywLevv4ghWBYhtzsmERzb9iJeykTkQGFHFurPUh6t
	c1tZ4ZCQXd3KE3bn3cBbo01MYqwY4TM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=flvCJFPP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3qUwzawgKCHAfWSbhXSgUccUZS.QcaZWbil-aaYjOQY.cfU@flex--rientjes.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3qUwzawgKCHAfWSbhXSgUccUZS.QcaZWbil-aaYjOQY.cfU@flex--rientjes.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804a635d4eso7186058b6e.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798524074; x=1799128874; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/+H+1MLGEc4MUEpxxBIOMdkJZTxAYIgS+YzQnYadOhw=;
        b=flvCJFPP7J1CmkhQsju1JdXsuJU6UK1A3EZvL6C8fXY1/1sLX4TAopHJJ/k8fEh4GR
         j4LkxF6dCft7Hb9sTDu7SdhtdQvFzKtBEI42nNC+Kr86BXDZnMDy88N1/GBTaQPxTyip
         VAwIni/zexdW8cVlv61FyZWjHR55C16ihCOVcvGU31aMujxHPXtcTmBbEuA75LdOxW3M
         UipzoSQBZ1dfEIcVxdR2MRWbaq18T2hr7oU3xA/Mbc9n4hrjlquyOG8BfW+RkqI75Fu0
         nguY+TmPbO+qCQGmM53bR3Q2VrnqNAfZrBAw24cCM8Zq9k7HdD3j73t/HBYiCK1URUyn
         dZEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524074; x=1799128874;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+H+1MLGEc4MUEpxxBIOMdkJZTxAYIgS+YzQnYadOhw=;
        b=X1ExKswQJ6fjKoDoxyfiVfgoyG7BrEvQHdD5JFdqr37voFGp97XNEjfIkWPkVwQ1Ws
         +L92CKfWF+EdE8Qk3mc/pu90afcR1MwkXahanxkZai2hjcAR0hpXZbNB/6JqgOCD83Yx
         qJueFV8bgLxcVe0itJoqCrF4PhvWYMdaxgcgxEQ8oGFb5t70zqCeJshIDSB9setoiTvo
         aO1sTy4PNMwNLdwYa+WDULnkRgQ8vNV1AbyMyPimF/4DQivSQTvSOO86KfgW2beH0ZLt
         XGmJCurClaw9HKoO6auUBmFpvRWiK/G60F0/tlFmMmuyBkitg3ymdFd06XB7xEngFSHF
         vFJQ==
X-Forwarded-Encrypted: i=1; AL+hErE5bugPW83qO9Vpkli17o9kk/OrVPUHTm3qboLZCGI3PyMiBxX0w4XcErGDzClQawsz7zc33Yqi+A==@kvack.org
X-Gm-Message-State: AB4q+uG72lZnh8OHO+kfgb5nzF9BI0cJOO3BzZTcVbSChl/L/y05SiPC
	FdMZnRa4Sp3Xw5h7OKaygE0ppmI/YPVcTKZZ95OvZCHRo6vDro21nChiA4uRDBbTXG9hW3ODeF2
	l5BgwKRufDSpmtw==
X-Received: from iobhi15.prod.google.com ([2002:a05:6602:1d4f:b0:9ee:2a26:9295])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:17a4:b0:55c:8ed:4db8 with SMTP id 5614622812f47-589a4f9eb93mr20661006b6e.62.1798524073870;
 Mon, 28 Dec 2026 22:01:13 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:09 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229060111.4114083-1-rientjes@google.com>
Subject: [patch v5 0/2] mm: kunit: complete the 2009 mm test suite trifecta
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1C7F5140008
X-Stat-Signature: ahaotf7gexrukpry45ahxt48m7kdp9pe
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798524074-612049
X-HE-Meta: U2FsdGVkX1+eyyYGJjjrP0P110gRtfyX2gC1yjRlFhNdxX9uOeiW8meQ6BIUC8AI5xejU3Ua9BqgLsUS8Eh8V3OCYS/11knaM8XyNwtcV3sIQt77IgzKCK4al9PkeOw7wVSgKxyRMgkptHrOV1K3PHhKYQu8ICE8cPIdIM8M5FVysNGvrdZJ/guGjeAfvj/znacY5yP/NRIcT+p6lRMuLZ9ExAIqD/9aBGJo/syZGPzHgjqL5Cb+6UmldqBYVBraNu9OO+GbTxXe5L39JtfHZZ2SSJQJ7/7U0GZBXtysa/VzcMM+cYBf+eI8flakAJCh3V+q8DVOslv/+qS42KRUnzdt1eUDy723lWKz56jEexKflqWgGQdjcoewiwEBS+JhqPxpvVQwx4p118zGFINCi23dN7TZsXYp2ASwMrdehZHjLu1VB1lgf4FljzuOKA5+/EucNHNtJO+SBQNlEhfCMQt5zKUfLEEB/qCjr2kA9MOY0Kb1yB8ua5taGFDQ3bXTgZg3qh7WiFrZiw56o1X7+cW0aVG536X7oiBve4VFOf1aH6ILc6tG0ncoKIrmK8SR2falz0quavqct/uMIlb3/+9e2AmDJye7w5+8+l5mB/hhoAWCp5yaH/NBkP2+JsMjqQyJaOFLTkmwk7DqgP4v0Bp37snB0fPOaUbiyebSivtYW/w+DbKBFY8/80O+tg06Iidrvw2TZsQYnJvxWaLrtaSd4DsGRGaLhmNTNTn0f4yREodrpdZ3URo8TZ3L6lwnmpfpcsy/fGYh3CEm67q9o9bS/UNQ7Qt+2Me3M8o3pyNTM9bsufBe5h7wcZgR4qXQshTY5tSAfIQoropyBTHhukMbEkNeLcBJ362URfyNDDDVfHDx3dqLrTo0T5sYBXbsXjxeS4NbMuaxz/RagIY3NzREsfhrvQeMc2jlEENuRtopC2fB36IxLBuEpHET8hD/OkpHugoD8MqZVeHUR36
 AzF2SVqH
 sSkZW+pcfjtRoPHK0ezA8KVbJgSD7ElOKTfvqKHP4cmSgBiOKAUfEiUYQ/KciJelrlNhVylOAMZGwd47zHR8oL1v0EuoHNBKXySTVCHpgAWhxdTWVoSm2Ns2PhHNiGpfW53xWkcDnvGk2nF9yYtBzgqmVbTySQBja5EwNqWo6oM8VvF1TjEfJQABlzNcF53owGSigZUFGyql883rpcoM2Z7fU/AM73+1GtXEyakVnFeHoU/httAVQTLYgnwxQA7RABXY7HiBhyQQyyfEnj/sfA8AqOIN/OtWQbrauqmEAUIXcwOFswJpIEWvIHvvRwvw0QUaW3S6skodBSRjcDVQwgU1soZ3q3OThGQYkbxOKGEMfrKdve48+okBck4WsOgBsEWOjmgQJfpjtSxpmTKx/vLK4cAKTk86NITkbTdM6C184BYmPXXbMIcbNvcxtKXVQxm1qEsZwJG3Vlwu5j7O99zGP43kiYcev4kNIP+PrGoh9lb8/tEztBQKSBWgVe+0ouD9PnYZg8meSb6+xPJQkshL72PPiIJMJFlIZanj2BArqTr8kxfNsZfeA9sce6m7QBWX01hjlXL4IlX5kLkltZTIUcahQm/BllYN79L502bPgWhHui33zoFU+FWCpNJLfcg1RE5dW2lXzTC3BSthda85G26HGZDt33XByrxxmGryhUGx37fp8bUaM4iwlyhGBrcNHYgrgVBfKweN+lpYDzIaouWAYOxM4+ZConwTsJVidRNoF19qSQ2E4T/967dElD4n9dxOTgDGoeaxO6jLgDkLZMDF/9s5MACcQJubivNoHRXc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
staged in mm-unstable.

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.

Christoph Lameter (2):
  mm: page_alloc_bench: add synthetic benchmark for the page allocator
  mm: slab_bench: add synthetic benchmark for the slab allocator

 MAINTAINERS                 |   2 +
 mm/Kconfig                  |  31 ++
 mm/Makefile                 |   2 +
 mm/tests/page_alloc_bench.c | 503 +++++++++++++++++++++++++++++
 mm/tests/slab_bench.c       | 616 ++++++++++++++++++++++++++++++++++++
 5 files changed, 1154 insertions(+)
 create mode 100644 mm/tests/page_alloc_bench.c
 create mode 100644 mm/tests/slab_bench.c


