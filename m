Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD7D4606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y2RonddN
Received: by kanga.kvack.org (Postfix)
	id 0D3EF6B05B1; Wed,  9 Dec 2026 12:25:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 036806B05B3; Wed,  9 Dec 2026 12:25:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB4B16B05B6; Wed,  9 Dec 2026 12:25:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CFD186B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:25:44 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 654991A0499
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:25:44 +0000 (UTC)
X-FDA: 85525121808.12.0913490
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6998A80005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:25:42 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Y2RonddN;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796837142;
	b=Z9QTrd2gj360G/JT4JFZNFVfbIaUxPV3T04FZiKQpylQK4bkmJg1I6hmZcta0Wzqo9qcC5
	LL8qO5cFnQ7kwCslel/If5l7V/lS+9VF3HVpIPCxMu71tJsRQFSlZgmDbyoAX72e0rLKze
	v0YYRA5PJIsLohCQmx68zyC/UyBRfrs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796837142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Az7vEVG0qbe+oL1/yfot/EcFXRWkGa7QcPE1kX/z3oY=;
	b=lQPTKLB6nItDhKhIEF45eUE0op0nKsZdhP9NhC1Qg1wT+wdNXu/s8uZDHH6/engIrqb6E7
	r1cAko+iMhaQVGNHTzYn9NJPvJC6rwB9xxmfmkar8zh3Zx8DesgU0Jbr6x4kVruatmKIAf
	66ni06h06juLrN2hx+fc3oc5BYswW7w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Y2RonddN;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b30cbfa628so8726857b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837141; x=1797441941; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Az7vEVG0qbe+oL1/yfot/EcFXRWkGa7QcPE1kX/z3oY=;
        b=Y2RonddNFg1do9JH5ZfidYI+8lnXLVHuqEfUihR+F1JqIL6Gm74k1IkItSugQ0ORkW
         PuCin1DrCye4H5Tx3p5b6waae7htVv3mtBFAKxfcn2vhClAEZg2gEb8B7T/Ey3T83z9q
         TYmSPX1pDphCK+ZF+mJwud/37oDMVrubX61+0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837141; x=1797441941;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Az7vEVG0qbe+oL1/yfot/EcFXRWkGa7QcPE1kX/z3oY=;
        b=b2px2KU0AmTLnHoVZqEbm+vi23VWbHaF7E+BTWgLyradJlFxD5bqVhEFC8J10PGiTU
         5vlIkdBx4mmtoY86uYOBc6+s3bda43lim8ixZlzKp/2dSXPYeyStPS8JyXgVmEcCAY6a
         iZBaHZVbSDQFhRrOerbZ6nXk+1v8yZH2yNZZkkJ9NKlfq5Glz/M+wxlXrfPX+viiqdla
         LBt0WSFHEBFNGd5KUbcoMJPwesD2KJzmPwKbRRi87M4jPGu16sWL3oAE3d0P7peSPdF3
         pwMpw30KkfgxsWmhhDlYU5VBG+6pIESh7X49WUtNnhNB+pPlhzBmZKbdizRLJVOvd7p/
         m8yg==
X-Forwarded-Encrypted: i=1; AL+hErHlqT253QaNIPGEvdEKyTMBhebnc02qTqP7Lzg3ZTDQpgZQRWKlY3elHhN5w3LV27GiIRQs2N6org==@kvack.org
X-Gm-Message-State: APuU4Z9iCsz4aJ1b+fbD9KEbOekbjRwpdNyhipJmmemnYeY3UOvKLyVK
	rLrcayouL/oW4ET69ewNxjEDk5NV1YBEuwr0Erd0ud9t101dQul+QN6I3mYjW/pj1gQ=
X-Gm-Gg: AZFdTZesSSLybT8jpFZCWHguo8/1+KHwvrTFAA3gRhlmxmIy55USA+CXq9NqDER1KV3
	DWeMhTB8jNEWzrdiqbrhVME9htT8idLjwOh9bvuiZgMyUa7sKqEIQNGs8/fjdMCsoGflEoyUzqx
	XKFaT+LVgPEIbhEkijPCQkxYpMmI0Ax0+6KXw5U2dzYy/1MV+3VVPCSo1raWpAk3//zai4DnF6g
	MXE7e8pEVh61N04ebxmPL/KbeKV31VHfr7nt7bc1spr5HwGWCxATE04GqwuCmbUIbVb3XSZvTY0
	XY9Lxw8l+ImM8jkNFfPcAuW50TKkx+8RfQnLZZGSYugDMkriDZac2ePsVfgBhb46cPVBrvonyIt
	eUPYyG0hhbaky4N8OGtJm9DGqKY7l6fRa3Q11tmaYViXFCZUzLJETmql+U9hmTvZ2GOhgtMy6D7
	V6mmd0i1jQdjFR1MPlglj/eb1FQOFr/2J/85E6I01TedbqV+z2E1sDnittYOQRPkLDc7Gry6FSz
	P3vFCdqH79jtc9NBBeEambWXmcJmu41BdjTMxjrm7aHlFLyLodVr7jxLfZsjlw7zFRcuUMNygf/
	PQmmhZv2nv+/arrDcTJnUDnBOV/3nPCD9nrgJTgZyt5mBndnTWgfLiFvT+fpd1wRXY4dVJdJsfI
	qY2Ih/MiO02Vycojq58X3Yc7qB/rgOKfzHb5KOjoDgsqmBjnpgXvX02XvbnyoEBB4QME7nJzWQQ
	IAISsvoeJtqKZfTr5VgSYLIWub+5Sb/HajnIXTrHW1no098vDS0lUxJhH5roGPfumN1I0dOcM89
	IqMCgyPCpVZ3oQlS+jI
X-Received: by 2002:a05:690c:c623:b0:8b4:c615:62fa with SMTP id 00721157ae682-8b735b8dbcdmr11569117b3.61.1796837141482;
        Wed, 09 Dec 2026 09:25:41 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73690b611sm12398757b3.0.2026.12.09.09.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:25:40 -0800 (PST)
Date: Wed, 09 Dec 2026 12:25:39 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, axboe@kernel.dk,
 urezki@gmail.com, willy@infradead.org, kernel-team@meta.com, tj@kernel.org,
 mkoutny@suse.com
Subject: Re: [PATCH] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
In-Reply-To: <sashiko-outbox-258040@kernel.org>
References: <6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name>
 <sashiko-outbox-258040@kernel.org>
Message-ID: <axmPE0p4ztR4jvFP@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6998A80005
X-Rspam-User:
X-Stat-Signature: uqe41m46yig73jr5r847jdfrqwnbgmta
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796837142-718059
X-HE-Meta: U2FsdGVkX195RpB2BXKRSAbZk74yHeyNfEs9wlej3E45sPsDkFv61tOH1A8UjwgWyhqD5rSxvk9uVZDb89eaZiIIE2rEMtOV96yaucpMdxNqak10fQCGkjezp8KqpEmeqBgu253/p3xp9MmD58SnPiW3rgg5ngiXjoCduH2o6uIYVM2yboPZZa7f+nbDlWm0YVi7b0dYYfStNSBZzfhXbxqrYGZ2roXwYOec9vrsanr3d1wKrtvIp+Eo5vZfAe1/2wPXkSyq1DCxTWV7xofO0rrf1MiAO2gsVZwtP5DUVyWqkF3rrwVcGRxRHag78Lkapxt0CU9rzUd0ZRpt2wzXOyiXJNaiD3XSfEtBARiVycPMAAtXZwy4Z4VETDn9tF+P3tPeUGXJ1OK03Sysc5hTC4qIge1vwSHdMg+mV4c6/6/9wS1ybLzL/fzw3b712OUHbqbmn/OLO+9yTK8aea7wBTX7K8QmyxjUqbW8PNnaXUgFbNKx0CdqKZtq/SxoTh26M9Pn+EEzvdl7g/PCBPist3FquCi/YF8sPV8kZ0kNDtumPM9k7B19mMChLr98DPUUqd+bkWOBeJvhuM6PuRpem5GYlCP+IL2DhyoRYmrSLGpHranklVTNI1BiJV6K4uDW5DYEradHFJM/E1YEMrCCSTYSV7rewUHoSJ94eIrsAZGEGpJgvwAc+6PX0oWEAaaT/xyp/hx93LasiyMaA0zdGgso619PTbmNkHs7CpfdQpFQvh/G/qN1mdFPQ7FELd3rnTcSHtykvtlvy+tP1yRqXNfdAxEud7CLMU2EItLShIW3BKAKGdTwY7T6VGrqoVvTMELNRGIDZ9MhzrWhMrV2m/y8fe6T/nb/erurFmrTfqlSm2YvmdRgKSSP6k5Xe2JR+10jmseoBCIgvSzaaA1xgb32obIBxZJVxRb4M3mnd3MJh1BGXDvy0D4zXY3lkSxkUmVvVYyoqxyMKZwGGjw
 1iujR/Tl
 RBYE+YtCeuSgn3GNQWtmjqG9yHjDosEZoEllCj/edCYmsbSxL+bDbVLmTn1KE+O9gzQnDYCT87by2WFSFOTN8FDB5aqx4zkigaeKJUpJQGbWAIjpueKbx0pjooM5G8VqeN3o22myKYY6Az+vTD5p+5WZKVZouQ0ohYUkYmr9nITR9/F+MvvkUDXIQCGMHsaoZBJnPoQng9ZGonjoxLAVM+84Oj0KDVtbK4UuYzECyyf2NIBPKSygGUnght0XViK2DgZLZ1UPGZAZJXqfye45xkDBRX4Tf6wOdl2IthRC5+nm8tcQWMQjS6kBe9VysYL0ZzlcUR1ga/SrV0vttNWkQEhbUMNxP44IL7orI8KfVsJ6v8+K/9kQrDmchX10L/kg3exUs1thibiA6P53O1D9FzkOKE37aApoYImLxp0KhjQA+J7QE1NUu2RUYYsGOAmzAmznPplm/9uT/dVlScrzPltnkEdZUDudwA0slV/E5EDkORBJGBInpZWNk4X429WWvsxu/Kf28IH/ethzDK5Lqp4cAoHAi9SZPZnanUwRuPHZmZXOt4/obcfa2lv+VCrE2sH5KjCexe6k9s+66ef3HgT0m++mh5VGLRJaOvMjZnC4TM0UG5yZi87riIi7WPGRFhra5Tt0xQaCrji2vlsGGaNRC/Rz9xFRdvK6Issu1XAGn5/vGKkVPAn0m7QiRxeo//4Zm3PRDLX1CqB81l68AMQIUCEsYt9wIgnCVkewPB11BzcmMc3H79k86tomiVrhlj5Oy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Does adding __GFP_NORETRY to batch_gfp actually prevent the batch charge
>from retrying?

The comment needs updating, but the code is correct. I'll do that in v2.

>Does charging the entire batch in one obj_cgroup_charge() call bypass both
>per-CPU charge stocks for batches of 50 or more pages?

It does, but these requests get one page per call right now, and one trip
to the page counters for a whole batch is still a lot cheaper than that.
Here are accounted pages being allocated and freed in a four level deep
cgroup, by one task and by two tasks on different CPUs (the guest only has
two), in ns/page:

               one task       two tasks
    pages  before  after  before  after
       32     140     42     141     42
       50     161     45     160     50
       64     164     45     162     48
      100     175     43     176     47
      512     270     42     270     46

>Can objcg be freed while obj_cgroup_charge() blocks, leading to a
>use-after-free or NULL pointer dereference in obj_cgroup_get_many()?

This isn't new in this patch. __memcg_kmem_charge_page() and
__memcg_slab_post_alloc_hook() also take their reference on the objcg from
current_obj_cgroup() only after a charge that can sleep, so if this can
happen, let's fix it for all of them in another series.

(I also couldn't get it to happen under KASAN, but I digress.)

>Should BULK_ACCOUNT_MAX_PAGES scale with PAGE_SIZE rather than being fixed
>at 512 pages?

Oh yes, I'll do that.

>Does routing __GFP_ACCOUNT callers into the pcp_spin_trylock() loop cause
>long preemption-off stalls when pages are zeroed inside prep_new_page()?

That's what the cap is there for. Requests without __GFP_ACCOUNT are zeroed
under the lock as well, with no cap at all. A call for 512 pages with
__GFP_ZERO takes about 60 us here whether it's accounted or not. Preparing
the pages after the unlock would be a change for every bulk request, so if
we want to do that it's not urgent, and should go in another series anyway.

