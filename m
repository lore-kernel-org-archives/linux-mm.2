Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46EB3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=awvhoT9+
Received: by kanga.kvack.org (Postfix)
	id 6FA2D6B05E7; Mon,  7 Dec 2026 11:20:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AA2F6B0602; Mon,  7 Dec 2026 11:20:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C0A26B0603; Mon,  7 Dec 2026 11:20:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33A696B05E7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:20:38 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5CD051C44DF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:20:37 +0000 (UTC)
X-FDA: 85517700114.27.E728174
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	by imf10.hostedemail.com (Postfix) with ESMTP id 623D2C000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:20:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=awvhoT9+;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.181 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796660435;
	b=TzUSJB9JqTjbt1XpAlZ9HlpLvFaZmSfqDEwrIKJTftEOJOBbcWOhia+NnJI3QDFPmeByD2
	3LO5wQcVKOWcZRxUPP45Q6ZELSrvsvIw+sxpdpms8QBEGBER5+SGaSbwv9bsU8MCkl2ssR
	h0n6Q3hPdPSYi2g+8ywXASr3vNYwLlk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796660435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZDNXZONS2gNTsa6i54G/DMKwVFzN/aB/seMc2feC5c=;
	b=PhMQFD0+AQ2fQTzumy7Ryx/DcpcQ/RIoRMcR4JGl97UImDgx4kjQxz1X5cnWDi2ElA1dTB
	NrMn5ZJldHNJ8IR+lA6FElFsaHue202fifN6VryQdyDzZpukxDxKeFoeUvtVFYw9qm9MXJ
	GxE19VuREvBjDO1+nPNQK2VFYRVEGRk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=awvhoT9+;
	spf=pass (imf10.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.181 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f20c3aaa5so299496285a.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 08:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796660434; x=1797265234; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GZDNXZONS2gNTsa6i54G/DMKwVFzN/aB/seMc2feC5c=;
        b=awvhoT9++VLC4JqN1RZ3W0L7OGlrWNN5MslP5vPu+B4XwCkc4pzmlZuco3pKqJcApj
         4saWRtzgiEO14jRPnaliPpKLJOmOWyeWsB5Dn/FpOsIybGzpi48ZIM3MwGTe4S4kZ1DX
         /3EhYrsjQL5rXzNADXO1LDEpxY5ECcj18ci4OACp941av+KT9+1s8GAgWMaL03U/h8Hu
         e4eP6SVB8EYtOVM+fXVzBkT9OvyZ4ho0I/NPL3xC09aVHfYl/QH3+tAkutMesiz/oDsN
         GRyTlk8t6oxkV9nDAQj9VimMKzIhsg3eQ5xrUSx4alC3UeqG/U+OZ/olYBQNF3YU6kAA
         JfhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660434; x=1797265234;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZDNXZONS2gNTsa6i54G/DMKwVFzN/aB/seMc2feC5c=;
        b=eOf/4keadcZY/tmb390Gbi/M4qAl2HYpTbWwYxOgA528pJuN+YEC9cH5OSZyLPEeYo
         Z8JJaD7kiaxapnSIKgr1XGdUXGY9jX+pN9qJYByV/Ul7I1PEd0KMhptmyKq4tNzPaJ66
         +SkcvbcsCx1IfyU2KRE31GZlMaivdHJmDU2mtffRJbTSGSMkXs/DnQ+1x30TfP54Anfq
         8zrzeT69mdKjSSOBk7L7Bp2l8rv8VcF+fz8AeCbLLNHLACgYDotLMihXOLsgAf9W4w6y
         CBiI7Ymy4t0FtEXtYS12HUC3/SoFfA4GB0PUbJo6qtaNKphA8x+Vmwm1/dT/E75Nwpln
         5X7A==
X-Forwarded-Encrypted: i=1; AL+hErFMNttOll6quvDVO+yHffeHCpG3cfNc5Hd4SX6JZeY0hUgvoBtv0etz3DpzfIzcNfSB4+zMiFzaBw==@kvack.org
X-Gm-Message-State: APuU4Z8QX5SsVbHgf07zQOobvH7Pnbftn0h51DvpwU61FJyZhKkHI4Bw
	GOSBYZzxuqe3vOSh2ATRzYZ7urcik/NY+4JVuW2aOfVy4vbwmnfqwINeYyaKYv8s9ac=
X-Gm-Gg: AZFdTZcfu3OhMdM5tS/TrSX7FTjS9oC3ElAh+WnRXGzo3B9Hu2E8mcPbKrjCs13eoqx
	2pYgaUgMWMLemTB/e09w3rdfVVHQuFErEJ+yJcwPqnesFnSM4LOXeqGHFQNS8FMRxioOHq8hc0a
	78BNlXPG33MbR41MtNmduweLdydq3pabQna3YnG9xvYUqC5+rGwk06tYMLRcqppe7am2dckhJyH
	Tg6zr8nTB8IatyF7KRBPs+Nqs4OStG1sHnEqo9rdIwgyuj0wPktWbOLTOOHHre6mFVSEMYZ7SQJ
	1qldXu0s5dMapxgzVY/75sguVNYDKJ24JgtsYOb7/Qa1zAFXjuxQAty2JG4dleLwpU8eSwogQAl
	OxCTSZWXrsoLSNrVRmJ8+zZrimEagob/J58XS3oqqPh1r2zwi8FJG5OqiQZDrVUT8W1l+3uqL08
	6xAMQJ86+PDv1c82hKb8n9zoaVGltGKBDC3lLVsjkzl+/viGFsDWAxXgJ3R/vo5tNuJ1SKt6XsM
	giHEeRpshK+odum3G4rSrZ6GYjSuTFK3V72NvWDfzTWkrrTB4PnNX4+FLBbOcN84OiNiErdbaD1
	oQojwNbzbMJ0jQjbAnp6d2dq2W3HiBmY7C6wh0DwYPfhOY2PImfEspbnF/sqlGHg0V4P8dAfplm
	7FUUCLzXZ
X-Received: by 2002:a05:620a:172b:b0:945:f0ca:436a with SMTP id af79cd13be357-94a8269901fmr1601089985a.2.1796660434402;
        Mon, 07 Dec 2026 08:20:34 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm957536385a.16.2026.12.07.08.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:20:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Zi Yan <ziy@nvidia.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
Date: Mon, 07 Dec 2026 11:20:32 -0500
Message-Id: <179666043235.2841792.13416252302668729373.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 623D2C000D
X-Rspam-User:
X-Stat-Signature: y579jpzo7dgcch7zru48o9o6nbm7c3du
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796660435-691473
X-HE-Meta: U2FsdGVkX1+JOpEV52rQW7mUpAT3DNzTvp0LeLNsL4zCeGA6P6akQOTlR9k9GTFdWZli2KthgEGgrMx+XXBGmROiD65kdeGWSPwLX/n6+565dP6gCtbQnVctiX5FOBbTBeWsYDEesWDrmnoIkihbuUnEYiCCzUdfY0icnjmvKOUyD7hLPMA2DyTePSSl2AkFD8a2Hm6h0XpGaQQh5YjoRl0Su9zqhr2TAZvZpfmwge4VZyNWiqZ5kUGVa7Nebo5wBNte3wJdwLeXGsQmQ3KXh/IH5H6nyryo5ff5jLd9/xYFsm8zAJJrJ9WXuaWqRvLTuHJrUi57wKAMmk7ufaWtTyMpahRXYehSdvw7xs2fhgQ8WrEz2sANFWTEoLo8dB6bm91njxKkIl+JNUxD+DkoTbX1TJu9EiezGoOinV5uUN7n26ZYrTUVuhfR1yV+rnhH2NuLuHGFaA28UbMEuEMq6Y71ne//XURiJRq5+jZhhsNgJsdIe24bUhkbsncTxDGK/w+Amzox7+vqlfGU/f2/mYmN2ljRcsam0wvQ7ZU6RuPftTED/UcvQ+7LiG4qve+qPdDZLrQQ9sQH2X0HAYo/0EN51Qcdbqh4MnQH/1Zg1UXK5Sf/9pEvEFmGgZClSaPhtkI2tl31RO7ZNW1wZewpnfL0VYvSQiDO9T0b084o3IIOvBOR4jX1g/1UyoJIbaYJhGH9erDfKRbAndfTyQhpcMqFy04wzs6cRiyIwodKev1iNRlEFmYSBpMMcTwZ8qavlFAL0ok67uYlMw2sc6OCAslxbEgefb3J2bs0uVjxFkhN3w5P9Uob0jRsNwRHj4hPEW+UEUFn/uK8ogR8P2Hl9UMKFGb05kvECYByEXo0O2/1v7jvH5tlTFQzixvjeV7DJ7ukaahRXTB8H2LWeDxBXmSqM0VGZSO9EtCy4S3b8fh5myqVxbdPq6v/YOv3gIZQvQyNhMMJfwZc4lR3Nvc
 yydGJMUi
 fPDfxsPRrrlXGql2+XwDE2fFXLPW26nq9DDsnykfqQbMyRa/aPVwxRHZTI+fHKFKPR1rdxyLNb8PzGKjZMKrdqlHrFAKQdwR0PlrO4HVsQGxEO3vHU/aLPLKR63PYnmsp0t/YL5Y4ej+J8Yc7W5AanbowCzBK5su9mFyaymFNsIXUIN81TMUl5l5F/iT7EaqPeUSTj7665d2ex5W3IJNg0EkWQIiyMn1W1p3bJgGuw07xedhMWFNJgH+9tubnb2Y4Ie+cnM4cHUaIx+AoDSqVj7avlbrkWB+iCXI+GJAyMlr5FD2f6luGuZ/pQN690h7RMLsRqo6TmNY86S2ZENlo3L0KB5lxiiD01ZAzE6UaI5DRRAax/Rjn24M+4Y4etH4yQFrIQ3GSOGVxHfxpQbl0Bh+bpdsB8hXaVJixdMCaUN6XQaBFavtd6akcUby7WBt2keO6G7hxDtOwgWPrbPuLyTfeHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 10:13 -0500, Zi Yan wrote:
> On 6 Dec 2026, at 6:38, Qiliang Yuan wrote:
> > hit memory that cannot move, and keep such tasks inside the lowest NUMA
> > domain around their preferred node, in NUMA placement and in load
> > balancing alike; within that domain they are still spread as usual.
> > Patch 8 shares the samples between the threads of a process, so that all
> > of them get the signal and the protection, not only the one that ran the
> > scan.
> >
> 
> It is unclear to me how these “counted as faults” accesses can guide NUMA
> placement. It sounds to me that these accesses are used to identify
> tasks for your NUMA placement policy. Basically, you are trying to
> 1) identify which tasks are accessing DMA pinned memory, and
> 2) place these tasks based on their preferred node. Am I getting it right?
> 

My read of this is that since these pages are ignored, the preferred
node becomes the default placement for the task.  If these pages had
incurred faults, it would have migrated the tasks because the accesses
are highly concentrated there.

this seems... reasonable.  Though a lot of the sashiko feedback is
essentially "this is a highly inefficient way of doing this", which
a brief look at the code seems to reinforce.

-- 
~Gregory


