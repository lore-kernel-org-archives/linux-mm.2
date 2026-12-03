Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8780F606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fqQRhifl
Received: by kanga.kvack.org (Postfix)
	id 042C36B05B5; Thu,  3 Dec 2026 08:53:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F35E16B05BA; Thu,  3 Dec 2026 08:53:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E23FA6B05BB; Thu,  3 Dec 2026 08:53:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BF6FD6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:53:48 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45593C0714
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:53:48 +0000 (UTC)
X-FDA: 85502814936.04.3B676C9
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf24.hostedemail.com (Postfix) with ESMTP id 06839180013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:53:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=fqQRhifl;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf24.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306026;
	b=p0C+QTNpe32sSQLN4jvTDyzyI5Vk4y3BVnAcJ3B20xIs0rpmaA8j7SxwNpVLxsny7FaeEf
	PkMzHj5VMBYn22BH+2OnehUs8nsYS13QdMTPSzJCt+w/tOs7VvHDiguAknYZwGz0v/ox6g
	8aNnKF6R8JYpkwnOKuYk685Qy74j9CU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=w6o7t13hF7kRAGH2+kW2nmQNQgs0dbPEKpuIAKMg2z702HMU9ZAAyRykNdf2/4b55tthHN
	pEVVaWmQOduO7dyqL0ogA44IgXz6VC+B5YuF4/tl7+UIEpiykIU0mLFQeyKxknUzrlG4Kc
	ebM9Gt15i/MYOzAMJHZ5n5Hyi1P6lKE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=fqQRhifl;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf24.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796306025;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=fqQRhifl8mzPTPgWisqD2uYyrmcwkLTklgNMKlBgZGGTNnjAvEbOkTI9Oi6RMMtP7qjZtm
	Y+Tl19gQ94e1lqvz9mq7N0EpUYmqy8J9pQvRYLenrLcXOzWl7hB5Uy3iTJ/e0NENcxlcjY
	m/0g4CiOL4iJVYoqX85tjUx129gVTD4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-371-A-6DfSrJMI2D4nQMMaCYkQ-1; Thu,
 3 Dec 2026 13:53:41 +0000
X-MC-Unique: A-6DfSrJMI2D4nQMMaCYkQ-1
X-Mimecast-MFC-AGG-ID: A-6DfSrJMI2D4nQMMaCYkQ_1796306017
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AA2FC18A5DB2;
	Thu,  3 Dec 2026 13:53:35 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 5AA891956054;
	Thu,  3 Dec 2026 13:53:27 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 14:53:35 +0100 (CET)
Date: Thu, 3 Dec 2026 14:53:26 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Nicolas Pitre <nico@fluxnic.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Jan Kara <jack@suse.cz>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-mm@kvack.org,
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axF0VqUwSjUTIZWY@redhat.com>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: wmAw4oRTQWE_OEBhPWFWy07Cvrj-mjwEMh06wSkc0XQ_1796306017
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Queue-Id: 06839180013
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 5kjp66upzbqckyyd54d1cnjn11g3a9p1
X-HE-Tag: 1796306025-464719
X-HE-Meta: U2FsdGVkX1/lrkcp1gGW30p8/4/7AIGDRU5gkaL11QLfKoNW/SannYLf9glnLSoKaol6DDzJ4IVae1xKCVTeonw0UEuwgJ8I1NG16F3Nr4mbOkmmQwXgWgXjTPvmMTfF/bE2JAd/f/qtFuGIalbOznsOoqddAFsMCZ28fto4O3NYy2mFKMH238ujD0ScuRZ85FF3zs8xThQsvxC5rBLHpsQkUiiZRVJNV87cHvSgcAtyLl+DyR0tBeB5/7ryvH+v2ItkO5zVCTgBjr4JBoor3eyDWka422Ky1GdjJ3S4nf4aJe5Wwu87yS04lysZiri9ZjCJFCGtcR5Z7SJ9tFpEOgsJhHuuExEQe3rMyI9USspNdnWfva4YEVX2OyS6s5dCPaxcWOpSCKLCc8E+k+KvxMJK8zTaTwOVSlAyq3Y5vN8/VqKY6WlMARsDSdFAYZe660YWyHCC30P4VHYXtSjP7CAgOeVJAZ97ewWj+gVHS4lA0hdwIwinWUod+eI1DP2h1nzlXdYfA5Xv7W9n/tcFq8ZaqBfdolwnct0Hmlc70mozh+XQ/KnhXhjewkTvIwi7rGIcpOte2QImdtXouctPA7L/VRElF2LoNyy0nkqS28vVFYPFb40Q8XLK+OidzqXBNrzQwNR7Tzr7VCnkzpBWYB1zGDhy7M9Bwz+siGT5qjVasKZYbJrJz8pv/xH/SGWLVuiLOm4UQfpzTpl6cyNpp+yW1WahajEzXUqQad0KuEKRFdfdRIguEdtAeAED4EdZO1fh0SBSBmAPhhszODZrNUGUA6Cm3bfciWDtrq/rLwnXSttFDJiKuLURUMiM6+um4rSAzGC5Fc7/iHo2PO5Vmk7ThT0mVyZ9FXLIZ+mEcGo9qFiymrjwOvpMit5kTXtuMgIH2hnRktknBCWQsKRD1l8WsrMpmE+4CgC4Ru/QTUKNHJ6vyS0eovwKqvvMpKD7OZj00K+GL+J0H1G44cZ
 vexJG6ly
 HSH5f7N/d7mfTTxb2eCDkJ9WyDa+Dl7hZRcBD6lxOrEoEXovLbhP5kpm4m1KaDmRELV7aU401Z3nyitnWp2Nle/f42rZZYEZwvEb1Y1/Ih/NFBgysycWrOGUBMjZMSSDZCVaAXD1o3GCcpyL1LvvlEVYp3wvCI09tRGXzbgnaG61qY42E+8XHX0FrI07kcZ2jrFVtUOC65OwChni/ocQwGiiY8mH2JQXi20qBvDM4NlOH2S5T19ehh8XLoRJMqt7CvcnyloUph6vg95hH0gcQceLMRgrb28Bbc+6/u1lvuWH42LM7lp12EJ2/wnXiOuNxKyl7ct+s2K/9nVauWdwR9CztUpjNIeqpifFXWg6QEk/Zr/G6C9uTvwWBYsWlppbDJStNlam2lfFpT9FoZpGQCZzjsbwYB4PgvVqhjic52CMqF9be02OubUnZNokFMr2UZ+7qqQJCqSulyobSw/8OiL3auYlHZF9nt+Wi+4AGXk7yQDotrb9vcS0UoTS+IjC6Ra70Kpjqw43yoAtI1SHXz2JnfwwGfiSfIDunIy/02FGZKScQ/94dBk8lEYziPR3GOKYeyFGQyFzR+qOpH/Ku/w+30O5c29lFmnfDNJbrOd7GR+xMHSal/HSFwN6WrIIb5ZaYZezKiA/cL58XHoyEPgY0iqObJZwBCXOSCzifyqofBX0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/03, David Hildenbrand (Arm) wrote:
>
> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
> the VMA flags, assuming that a trap instruction in a VMA implies that we
> installed a breakpoint there. But we never install breakpoints into
> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> trap instruction at the offset of a uprobe, executing it in such a VMA
> will find the uprobe, and instead of delivering SIGTRAP, > we let the task
> loop on that trap instruction forever.

OK, I guess this can really happen if prepare_uprobe() wasn't called...

LGTM,

Acked-by: Oleg Nesterov <oleg@redhat.com>


