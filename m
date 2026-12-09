Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89B2A606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=NAB4mMCE
Received: by kanga.kvack.org (Postfix)
	id 9032F6B05B0; Wed,  9 Dec 2026 15:31:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B39C6B05B1; Wed,  9 Dec 2026 15:31:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A1EC6B05B5; Wed,  9 Dec 2026 15:31:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 57C0F6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:31:06 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D9EB81A02BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:31:05 +0000 (UTC)
X-FDA: 85525588890.25.DDF7D40
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	by imf11.hostedemail.com (Postfix) with ESMTP id A1C884000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:31:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=etsalapatis.com header.s=google header.b=NAB4mMCE;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=none;
	spf=pass (imf11.hostedemail.com: domain of emil@etsalapatis.com designates 209.85.128.176 as permitted sender) smtp.mailfrom=emil@etsalapatis.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796848264;
	b=eXxTfXR/DBnO3FEfvaaLHltzEgEz1NCgCb43h4kNeMu3t0i6JVEw6I7dhRk9fZTousnDoV
	3nB9PlAsLy0RjzzM1dwhr+SEPyiy3AUCEcZ2fLZhpbrQosQ66w3b7Zd0h0FBP/z8FezmTt
	vAZ8rKoi6LuOaW5HOVT7ZfBsR9qq0bA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796848264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
	b=lahD80zkyXL4rFIoDFzT9RiNn9nnxmmYNCjwnuvAx0fzqUdgzle4xVXANl69fvMxRAwwAs
	tcc7cYfwe52Og0RoF1hh4HdgGzPak+3/Ze+LQu6pDH6BKMaCsIEMHPWbx3GW8sow2XqOtD
	xxPNO409b4Dd98DSPP7nq38SWXtiTlo=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=etsalapatis.com header.s=google header.b=NAB4mMCE;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=none;
	spf=pass (imf11.hostedemail.com: domain of emil@etsalapatis.com designates 209.85.128.176 as permitted sender) smtp.mailfrom=emil@etsalapatis.com
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so13035367b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 12:31:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848262; cv=none;
        d=google.com; s=arc-20260327;
        b=SCRNiaKGcDWSOhffH+i9xmYU076RlgaGEvbCi5VDG1qQ5rxon5RFBaeMKepsDzxKSD
         TrWSv14Ismas2c+9BZeqp/YKvvVy7LNMkhKnHhptBf6PHwZyG7+Q2G7GbaCGK3edLZ6s
         s2pDElsd9d/E0KaKAuug1ruqf07YfsyDeLFoh6CH5SJPGleq/iGmcMoMcN0OSj7RvDfF
         Rlk8fjJu8Ok0A1yYQ0kR3LsENyszYnl5hdxXJQcidxGoWbvZIR7wSCKS95J/9xEzD4xe
         3UmylEcQYfOEFznSzwSSuBbpIwu5f2v/WJk2saSI5mBK7u3bq9p3/8D5VBDuUKHlyxWI
         j/dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        fh=WPDavJqBKuozR70vFGji7AAOPhekveCT7WHsNSU3vfI=;
        b=Q7QL7vmhqrXhB692FaO7QJNljf2pGtW4lUe/NX4QT9VlmZc5fAAASV/7dwUxiNYXKc
         WtHDYwcvaVc1qNmoj2ihlNOX7UniBHd+Nn4IET0y0MkbKOVuzSfOHE3CxlRnMImFKOlG
         fTXPgODwbHuuP815Vr4u5CA1nL6ediTdNdux09hq5f5ZhBUFWysWrxPDlCjL6zKHL9up
         +MPVBXzhQlqBBajR8oRd+10N+3elqH5ZGgMXyf/RMLbtbXn32x8pnjkv1leKaLjqneik
         3+Ma+vxM47WOBoaPjNycS/q/Ir2hraw6rzI5cAkAzZonx1bE2aRKq6aLJAL6iL8/MIaX
         5KlA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796848262; x=1797453062; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=NAB4mMCE2xIaE7DUqrka5qcrnPc1xgXqQBUlwRWjAFhmk3NTcJeXkV0Uxpdj+6+Yu8
         RbbaOfBzPNYrNhxnpfiWx2fl/K/q14YxG8Rk1xr1OIFGNVN/IbqIVKs+uxusJTlLlKCX
         /SqB55EP/F4uGzQqeF12DXv1qT9nY1x7vm/4pBtOHZYfGWFblANC9aBb7lf04SfrwkaO
         EdnFVuS2+hWp6Lf1g0TpLsS+6FJ+dQwaVylQfT8qLgK0CPf3DiGPa+pWrKs2/ex7Bq9U
         sJrxcP/zobCJDQ9hRT1EOwY0/1zkH3yhkI8pBwmTvb4E/EfI44fjDmn8G4VwxVlgOv8m
         LGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848262; x=1797453062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=UuADiNeab/j4YBLjg5TM2HGpGz0T65Fi1AuAESsyKVorgzYRzBSaWPxHiTr6EEK0Jv
         qbRI5/qy4E0lLkKd4/4/ejioWcXLwq9e4zujMfOOb+c+0QdM4IKBMHKUVfqq+2sljzqk
         wEySCyeKfx920jIUiotkJJ08ihKulsTJkAPKHD9Nr7qwnfe9UmQGGCURH3i0lewBLoMA
         xGgaSacAkr8vszlw6swYjSg8Vs0dNo+d8MukfkMo14UA5CT3VbJ8O60z49VtJTlAyhar
         6BKsCH9fCQohVUEG+laK7pPoa88OsE4Yf9xEvdTLC22RsvzFKbM7l+KRoeY3vRfy3PKA
         GOjg==
X-Forwarded-Encrypted: i=1; AL+hErHRowSlmqYJYUfWnZMYxWKuWuPaaphtbVixniI6F9hHoSJKGYoxxH1UXbPENsh3Yd8VjAhp/xAhKA==@kvack.org
X-Gm-Message-State: APuU4Z/BxonGIpPbzcQiYrIYjd0nRrFR+kDt985CgCOjBGzIzOj7HLTY
	qYj3i6+y6QPEdPiXQwzmu3is5RlRGgZlxMWMKHQUpPxIabPnVPseIf2LRWn1okmhRQE/9PBmTX0
	hSe1He2OvaJu8Llh3fbJ68xRF5FHTb5kFCAk70T7Vug==
X-Gm-Gg: AZFdTZeGzheMRgJTDDPbP1DRBBUKN3S0bqV16xhsWEfFb3EnqwaKN1J2Wa9ZqDJTVBv
	ttMc2+iYmyLqOFSPjkoy3bi1FWDCgc5LHLGJ04mnFf/IvQgKpIsXu1v53ekfM+ZRR8R+jsXwR0l
	SOlJb8GPFuE6fTMBcbeYgGUv3gUwqrNDB4+cZzK6rwxGHM/8f1inkzOjDjvKSxjQ0KD30uRsuSg
	QqMlgKrNMiWZDSA0FoI4DcH2TfVDoeZoeZ/8kK+LFN4U1Ex7duuV01onY4VZkTM04rSb2dXv5oy
	HyBoQttmlHVR2NOToKf9jvutEM2+jbtNwUxVjI0jj+ZfBReug753KbcAAZAm1NJzmrbBCAjbnGF
	Zrlwr3QTZ10Uylu7iIswJLphzf4YIj584hcWt2X8NRwO89Q2GYXz2eWIM4GyWJwf4XGk/UbTp
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr15972197b3.32.1796848262625;
 Wed, 09 Dec 2026 12:31:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
In-Reply-To: <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 9 Dec 2026 20:30:51 +0000
X-Gm-Features: Aa3M54pjOjiUjJe4BJAAUTKsvof9GQIkrEMJuaxndH72o9o8uVPZTw7G2mYRd4A
Message-ID: <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Vlastimil Babka <vbabka@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	linux-mm@kvack.org, Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: A1C884000C
X-Stat-Signature: n364u4f6xiujihopg6ezyngbdqqqa1ur
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796848263-402066
X-HE-Meta: U2FsdGVkX1+aEy/gMJJq7XGeN3lCjnzPOyf49DysNM1kle5VFNCmYP0580AEEgEacmj1pY/QTFFZjoQLTBeAhA0LoG5p+3a20nW0nR4tdIgYgKfIoUpvZz/l+aUGJ0XkCFT73L9i2AbhPoghw1H5u8aGVBvhLHpUK+L9OOdmjACAN3Qg01xjF5GlA368aGwevBub45OhHuUZFN+7olFhU5lFmJ8kDJls39Zuq0KrwoAIjM+gzkz4NUeMZTrEPaZ5o+yv5tLsU7STkWoMsZ7MMM/J05heh8O1V39c4wSPHREkLtQ+Jpw1lDqd0lJuRYmdIIIhJRMi1GAyxhO67ghnVLzy+A5+8Jls43Cg2jXbbqd9QPibakiP9NscCs3HyjaiqxoAPCTG9VZ48esEHhQ10ybuwm87po+YRKsBEgI/691rAX4XUz+Fw3F2I5DBx/3Zitpn57+ipWPgbTOo+sFmrXYzL49MF+KB8RLI9D/1JReyQl5gRn8cOQ24qE1DsfylPyFSuwv+XXE3EubT08DRmB3P3hqwjdYMgLJIrgDO1aICb2g2+CTcgjPn6uRwHVkHU9iYS0YXETNX9irxXsxY0pi5hGyJiMRTvrtWIVuMRqp0whe8HNMNJ6sDgAdoTcxpOkKSerGdV9NMqG+AfXBC9W5j0uJyn4+FMfMSR8HpPA27whvKgyhKjwoNdqHwikJxUUOoJUXjcgHKgjDn9AypB8MY+g8pCchNRwNz0bKAx4yh9gM7LTVE1SPA3rIHawx4Ow5jJvJ34XeJKiZePC2Whp1igt87A4A71AYulfPcZOMXEjLQYSG9BtIC5CKi6HKW8uNkwTN4t5DFz31Ws3KCiYz2AwKK7nj3hOwhlRYyMYJcPYZit5p/0fP5f4w7RSFVJqgJEEpDasoFTbE6H0H4JsUgTdoEutbBYdO3WmvtSIsW1fRs0WJW8bcViempshcIPDrXVWzWnDSw0D4honA
 1bkWElIO
 AtRkb8U6RnbWsIDnSgTN4oqLESOi9sg8LzSVQuVwqUuRPxvmtkWmgJUWz40eUsbsjFMEYORfJErxdBMZDssCXVVOtVNHjY1VwTarCZb3TX0oTZJcAJwOOI0K6ICXsmH/dYKR+hR3t9Zze3CaHK9UyoHXetIqO4lgdwEQWRlIRnu59FKvMv1GwddGO8fwCWY7CMdd1abEkiD6FwG9OetTv8LweXiL3LOMNyDeTtSnaPHznUAgEXur7Ui7aZkN3Hq+xHeZxctjZ710QVb6LgVodHWp6s79w7x3WGPK30iIKcS3XOCtobk4lFAcbXMTEaIpZsm8F32lor86+K7u+sm0Q1I/bbXZwfhT96i1TYX8IA2wiYhyNfr1BupCyyidX7erQMBRwhsOWanlPNfnOziSRutTPUx2WRWKRH5k9lBcTB3Pu3rZIHEF99B/QDDoCRLreLvMk7N6Tffmj3pzvSj+KhLVRjQnKzGIILN2NackgyGrtZROoaC5larokOv0rpcDg+YIBtQtQXAmHKOlyBxuSwPWFjc8Mp+1TwyBnaSRbmHsr0B7B5AgFeizaofxV4Kx0kgmkEMcbm7/mFYo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel.or=
g> wrote:
> >> Which part?
> >
> > kmalloc_nolock :)
>
> lol. Agree. I guess it is in some ways :)
>
> >> I don't see any new concepts of failure modes vs existing code.
> >
> > I hope we can sort out the rough edges.
>
> 100%
> That's the goal of this diff. It removes one of this rough edges
> for user's of kmalloc_nolock().
> Today it can return NULL when another CPU holds zone->lock
> or n->list_lock. It took long time to debug in production,
> since it didn't look like lock contention at all.
> With this short diff that rouge edge/corner case goes away
> and spurious NULL returns disappear.

Following up on this, should we take in the initial BPF-side
adjustments and look into modifying
kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
and making kmalloc_nolock
more robust are orthogonal. It makes sense to use the least demanding
alloc call possible for a
given BPF call site imo.

