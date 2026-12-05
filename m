Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 189E0606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KE+eNrUp
Received: by kanga.kvack.org (Postfix)
	id 30E966B05B2; Sat,  5 Dec 2026 08:26:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 297F46B05B3; Sat,  5 Dec 2026 08:26:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 137FC6B05B5; Sat,  5 Dec 2026 08:26:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DC5B46B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:26:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 61B431C3E91
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:26:14 +0000 (UTC)
X-FDA: 85510003068.07.7BE8E41
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0A8EC40005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:26:11 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=KE+eNrUp;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf17.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796477172;
	b=lmOej+lJxA62HYvU8ZkZk8eXyN1w45smjInJ4dFb7oxS03ID7gCaxytA8EEoTDi/M8XmGh
	J55HgO7XVBoSVNZMM+46ShZm3f7+zZzyZQxLEsEkMUAYnHUUE1VVG4FPBSE8aIbjXdw3nJ
	0m3efhledrQmoUIqvEKMEcAxVlmdU6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796477172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/lvHgXiV8tcNc3mlqVXkc2ih0MGoIS0L1VE7Z3U6gAw=;
	b=Do6h9wZ466hgr4qjT6UjCSAhvh9NLS0AS334bMIE4UgHwROLj2BqGbaSZaDsQ4BLI/R/9D
	6OwProVfd74AHWJhL2tHS1/JzDAtMlXBhTo+YGXRTeDdSlUJY/ObvPS0hkCerpiT4liDxw
	xChacQZSukFDJ9eunfhLN2yyMyY+n+o=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=KE+eNrUp;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf17.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796477172;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/lvHgXiV8tcNc3mlqVXkc2ih0MGoIS0L1VE7Z3U6gAw=;
	b=KE+eNrUpzXmjY8emrZQBQVYhmiBHfrique8MEq6LZUjGeCq83eGpJCpZfYzt0rsGiC+pEy
	DvC4qc0KzynPYkUs+COKnYeJmxyU94azLx7KOPjfAPXHLjjwLoz3rWL9YW6SWbgnRWvSr5
	35sMqEqyJUJHi1fZP3ktvjS8szKVu2o=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-463-9srfJO4jO-OfNUbieSAXaQ-1; Sat,
 5 Dec 2026 13:26:07 +0000
X-MC-Unique: 9srfJO4jO-OfNUbieSAXaQ-1
X-Mimecast-MFC-AGG-ID: 9srfJO4jO-OfNUbieSAXaQ_1796477162
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6D7461955F7C;
	Sat,  5 Dec 2026 13:26:00 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D10B618023DD;
	Sat,  5 Dec 2026 13:25:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 14:26:00 +0100 (CET)
Date: Sat, 5 Dec 2026 14:25:37 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: sashiko-bot@kernel.org,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
	David Stevens <stevensd@chromium.org>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	Alex Williamson <alex@shazbot.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
	Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Hagen Paul Pfeifer <hagen@jauu.net>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Sierra <alex.sierra@amd.com>,
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
	Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 23/31] mm/mempolicy: check access under
 exec_update_lock
Message-ID: <axQQ0c2_O6IfIMKI@redhat.com>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
 <sashiko-outbox-251536@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-251536@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8Ba61-7GtxqfNd4GCM-3-7Eo83y5fiJzdf9J0BfUnxM_1796477162
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gz9hn3cimca8pwdfhojn31u35if1y74x
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0A8EC40005
X-HE-Tag: 1796477171-444632
X-HE-Meta: U2FsdGVkX18n5b90cJOnDNXLNBF+d9C1Ucdyt6XTAcErrUKAbvQkOjdeKaV2N1Z/8ePDmJwEwIvK3zEDvpTX87PvjGQ/NdR6EyeL2f4CkZNU2QYwq6JAK2JdrlTO1LIbUx0qBVJY/3xqmIpMZAYjFoYNx9+JfFa4TThW8WjYPv/cz7vQ9gHekOrFd+N8UJDRcS6L4l1e/Srvv0QsEE9KAOrrcqPvqzMp1d4+nBckA+njMW8s8Xs1/TIoeB6LqV1WoyfA47Jkqj2Fl9gf0B7B8G7FzX43G97/i8Tb05tRcYU757fpoHZFfSSYM/vaeow9EmmBquwuGkFFKDF9BktGNATBLM+BEYJtNO51kcQsoZwICZ/UlFDArIMZE39ggJ2Ex/G/HqwsweBOGOJFaYcCugY9+yYXD49S3ELd2otiRDQsVIrL4kFbWaV2YL7pH/xkNi4fYbaTP8GlMQ1DmAUlNQr5wtXLl2mj2jaxhiUXGeEAcjQx3ZiOSes4CFtQ5w0atKOolYIvv3SMvQK7POAxYz32llNW2G3LnnN8SraUrRR95QLBTT9irx7yizKBnWa96hZZt1yr2kMiW3WVaGkQpWQLZ3oWvJ8L2cMx+X51YvjY98o0pMeqI64DEuupZzTQlcqtiY7z9WtYiez3r9Z8uX5H2Wkbm2p+0OSvE0Br5k+M5fpxMYqvi3TOPAeJNo5g8Aoj22sS89iCDwG3SdeWCW9xUhLSRel73IZDZgkIcFoFNyyshLvxvxbGmUELYpgRzOuKflwK0R+83HinwrRf+do9yZeXcHInFi34NxthPX2rzkzopBMH8Bk3uHafFtrrylQdE36k5xfNk7GkePox8CFs/wmKzRG5+Qi/APdvqaP5foG8XrdQfKmOS0RntIoa7Ous3y39yZ4fzvp1Vtu7E5ePsrFlnmH5/Kgt+jz0sia4Fn2yA7qALoKeypBO6g9y4oYQqtZXDFdrGAv2TXx
 AuGE/d/n
 FZPK1Jm34kuH7v981acK8//r3bKqxxE/HOZi/RIRe8+NUUOPqHCDHoFDdfg9bgC/KiA9WTUuHy4YvIVsANXvwqg5D7lZXCgcLwOVYDwPVGHRg8wj0Rj+jN+AZLEvA67GfC32NodSdDyHBcIoz5c4ET0JGGT7aHiTaWUaiqTQPe5JINa0/bWmeAvmnoXsJXTKc6YMh7zaot+MkIQEA78/xvadHzjg5YyTWwQqpD6WW3zcIhsocXs8ubn7VXOgR7rlejMrvwEWPp11kULPB08e9hK8oxL8Bu6SKXhPGlbit/nQQrwum80pPFgoS1+xSHw/lqSoUjJzRpLmCMRzNPTaOYbG91/75xIZbnzXBaM4LJGyQPPXxY/u7RWuGf+aiktfIidSMwPmNtiOcISORtv0UsdLR1CWzfDmhfOWh+aXMokKRYQkw7OvgDlwo7l9It6qxA+i6v4s9DKziuQZ3Msmc0B5xmeF8qNLo+4ZkHysxQngo6N+Y7xEP2fypSCkOjhmax/OZFVDqrzmAA04Ee7jRKrK9jFnGUmHcv2iNmRvnn/alKRfDA3IpooLPezogmPauExt18danQQrRm9Kz7rRBSZ+AMpD3AToKVs7yzER3+sc7ZKeOC/jQ7pkEiZTIdAjkJ7EBU+kpn+See2LcjhCcxi04vKabqeGotxDVf/365qZtig70ixAIuufX6M8JZCdw8a1rTnvQFFhaISUWPNsbFrOF6N030xZI2r27tsMeQf3rNou/1dobWG0h2LkRmLC5d3J10ujSwpQ5PHq4AeWQP7uBtUdSV8suCpdsySIpySQNkirVJhL6w9VbwjUpSXOJcLrDyx/ToFam4e3oyTDcLEsJDZVrgK/ZBlFNEcNK8U3aOL0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, sashiko-bot@kernel.org wrote:
>
> > --- a/mm/mempolicy.c
> > +++ b/mm/mempolicy.c
> > @@ -1981,6 +1981,12 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
> >  		goto out;
> >  	}
> >  	get_task_struct(task);
> > +	rcu_read_unlock();
> > +
> > +	/* Exclude execve() until we have grabbed the MM from this task. */
> > +	err = down_read_killable(&task->signal->exec_update_lock);
> > +	if (err)
> > +		goto out_put;
>
> [Severity: High]
> Can taking task->signal->exec_update_lock unconditionally here deadlock with
> Landlock thread synchronization when migrating the calling process or a
> sibling thread?

Another reason to avoid exec_update_lock in landlock_restrict_sibling_threads().

Mickaël is working on the patch:

	[PATCH v3] landlock: Do not hold exec_update_lock across the TSYNC wait
	https://lore.kernel.org/all/20261204111754.1452982-1-mic@digikod.net/

Oleg.


