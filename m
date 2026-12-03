Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24414606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TR6IWE5J
Received: by kanga.kvack.org (Postfix)
	id CDE216B00EF; Wed,  2 Dec 2026 22:37:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8EB26B05B1; Wed,  2 Dec 2026 22:37:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7CA76B05B2; Wed,  2 Dec 2026 22:37:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7FC656B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:37:15 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2DEF3C05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:37:14 +0000 (UTC)
X-FDA: 85501261188.28.A11A7BD
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4AF7E18000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:37:12 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TR6IWE5J;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796269032;
	b=A+t29WrSnJpPDwcjH8HDxFbfpAHhflIA/i+6aNPe/7E7s54kyDHWiAQa8lVvdXmVklJeVz
	DcMRKYzTSbehEDwjzZY+IgvBBrKDUB2Ay1wW6jkMZaqdQ+pddbW3/wamxUbTT3dE6vJSeC
	8NooHNPbG02N/6WT0TstPlRXxAnga9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796269032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jHjaTDbWEBlkPxDqaHOrJ+9jlXvfiXJlCFLXfA4zE88=;
	b=p3TalRBqA3aKrqHF4fSgrDj7JVRvKVSJiSWXHfORw6qzdpCZpaA6NsG2HesVU6zbur/H+J
	t+9nED+db2G1Wbp698Gpm0s3mzFHGFOAvBfy7UxgwlkDv/Zy0t8tyGmtnEZzebbeg35+Rv
	Xc0wFQpqqSCTIYUO8dFpjvLt4clrFfw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TR6IWE5J;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38644aedba1so23324838eec.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 19:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796269031; x=1796873831; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHjaTDbWEBlkPxDqaHOrJ+9jlXvfiXJlCFLXfA4zE88=;
        b=TR6IWE5JTs4hEv0Pthm8ikjD+4JTI9xii57HhZzCgtlIl8+yEFuYyThZ6lR5XNd/rd
         IbpsjdOmOFliU+u+ubBkh3N/8LvHaSAhxsovapN59UMIK9uPPJGy1FW8Ff8moTD3j9Qi
         JP4ar+lBkVsprZ5mrjjdej6CLCK+so/U5cvKA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269031; x=1796873831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHjaTDbWEBlkPxDqaHOrJ+9jlXvfiXJlCFLXfA4zE88=;
        b=hziAgqcby2pdwmPEkATqxQQAc/nDKuE4WOVn2ZjTIggqkyftbBh/RNE/HW6vd3JbYo
         ClpogHBBiuF8OU7MCrWvhQOjrFKbyewG/9RgxwkDICNVPPAfjF0WqxTUqdJdXQ6b+Mkm
         7TcswHo1FOI9wDTIfsGhe+iJ0UwCa9NpWOSy2O2LeLvDCe6pWaJVe+zywBsUC/0avjV4
         FyEmGk40kkLe2RggXEfxcmAPKp47o8X8MhK4IkZcRYOQy8lIE0J9yvtTtGFPT/dFPN6u
         vMt/PHXCG5a3pdfNBSxPVFzZPXuPzRbk/wIo/AlcOpHWgC4+Y8cOKEK8+bEYcArLZR1u
         G5kw==
X-Forwarded-Encrypted: i=1; AL+hErGt8QEBo+fvaF5NwPWAczYIosOYAhhr8L6bnnxqscUgRKH1AQI6p7U4Cjs5L5RJlwN5nrf2DsNwkw==@kvack.org
X-Gm-Message-State: APuU4Z/1hmBoVv0x5/tj0OLlORq9OHi0AGMi9ygBIKZhR6SfvKwnBxv2
	LO9T3RaMU8orfyWTf/VgOXL+Bd8SKyLiBcp/1EK3z6E689Y3g7xWtbif2K3oPA98pw==
X-Gm-Gg: AZFdTZdyA9uCCamwhR97GypPcQm8uTcFunQ+2y11WHS9/OpApMQawRnM+nLy75O3uoL
	/NTX911nFg0NCLZavAU+lxlSCYKrEGQ+yI6wLKJAJ2r3fa7lpdgBOqh54GqBx7USM7KUijF5B+S
	+GrnvQrn3ofwNoh+DbUJX96bh1EudCUTxNgBr49FBWkM9r0GxlKgY+m8niMslzEd/Sluysudeis
	rPkFw/2Tr5E9xDHZ4uwAbphrzrgq9v+Cc/OlFuxon6reCkAAzXbbBp6bK8vxRe4RThf4TGrNhL7
	qxb4km2Ok81ZqRInFTJlEb9354IO3VeP/aDHsTZkt4o1W+FObMu5MN9gKywkWJMUi7tWJVYSIiA
	ZLoKGP36prwSvbYf4/Ki8d+j+zAXZKdF2jO01nU1zsgWI/YGZpfE9bpM7CUuyRqZ3uahOLW32tQ
	09LD1sct8PBooJOLzgOFVIPzqnO0XeLHtL09Yo2Jry0keAvtQUWDMzw7Bdf78VWT1ZysK/pmAK/
	HFajiZj3JkWgrmcmRrFCLsyIFNIFfzqw8z7KQjAiSpEA9QpWYSRScIVbQMemVp24l3ilFwohwQM
	f/Wlu2O+aUfsDo7hemu7Ss04eN7je3sDz4691jFu9HuUHTydHBkeY1aS3/b7HqUqnHbf9A==
X-Received: by 2002:a05:7300:ce93:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-386bbfa6402mr27494272eec.32.1796269030925;
        Wed, 02 Dec 2026 19:37:10 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm85930321eec.17.2026.12.02.19.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:10 -0800 (PST)
Date: Thu, 3 Dec 2026 12:37:06 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axDhwDyXvP7jRmoP@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 4AF7E18000E
X-Rspamd-Server: rspam12
X-Stat-Signature: o45sxrmuzoomazakpj9n494zzpoj6hwy
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796269032-72912
X-HE-Meta: U2FsdGVkX19j1/CGB9unK6j4FDeEIRIpcPuiXtZfZLC5eG3pCeqrnOBC2Z7cXJcmxRZ52lHhIM1Ovln/PUrVIrIaHSRCJ9YKCIIiXaJN+XUfSXcZK1ucLYlStAnPWlJ3L9Ir2roe1tMi8Lcf8oJzFEThwdDoXrr53kxFdqGtU+2rQTPzwJYsAbVpcDxgk97IfXPj0Szq8r2oxR6sdVHmHtGrJEwhH31ByDAm/DLJXK1fIHCZZ9FHjkAjCY0/jclRJBS6EMphnbFNat6XVUQnyXr8TzedEMaTbR5Ufcql4XQ8Nt4vYiue+A2xEONGAIlwSjpcRlUA8Pv0q0ocpmb32TbTOyR+KiXxhEKpkxlYD0syxh9HzWBxB5aWQadDB0rhrpOphaDogn/W+yF527xhe0KA9X16wvLS2wHW9NTzZz6+v7m7AYB3NfUr8cuo+5qznYozfP7sNCU7u+OZQZoFajoKkutwuXg48eXFHHJf/T4zsyGnXDehAqKlqcdvMHAUARfYpWaI0MGYaYmB/mD2x19duj0S+RiONH3FSgeDT3XikYbGumv045d+OAr4XhpufLfeFauTnwoQVm71Ja0xuM205xT62OktjUY0B+E99qPGfYypyGxN7JkHMKjxkAP0xzZbSjZrMc/iE6EKYpAzZeoCEE0lkOyGVs9VWgo5g8lFrfOqrGu7ta4DNsSFqwoE2nsGTkTAF67SxFAwuKCwKT9YMZMOq/VWUUX82rs3da0Kxk64sWriR1yhCfkHJ9mxaLys6XD/atF5jlTYjvjhnq15ZdCCHs/8/hfewNJboINZrqwljCHeOu8s5yJnUZskQVm6yTjdHuUsKmWWDdtO76jI9MiU6q9/4+tjG0Lz3h3tncQ53VpImAI0CN8cY550NWMgQ/5hIvqrUnm45bOXLX3ypkltH//Q9LWwQ3DC1E6VEqp4F+mUXTmoHpoljYYlQqCTGIrV4Pr+xMtUL6j
 NTgj+qqT
 n0M/OkRTKpvlunr5OY5UNuMgYUX4rOTiQwKuCWLnOSswpfT1+t4j+2vUXBw8vwjR4Im1Mn1S6i3xXHtRFOrOlj1uesZd21002hQn2gQdSy8JsL2XhEZkFghnPsQp6s7SckNwxSoAv5obkbU9f0WTfNVKM4EPJPy11aRa46QSwPIF7hWWK4Q84zfF+Oa4BzuOFYHejEcpH5tn+ZVzt1W+uqguFDZF3SDAXPfRJaybviPMeGfSUsEoq4lnD7/7g+ElTrGnooC6fCS7SPbXkve9smi0Lne2LUxBtB8RE8QjunHyKwI4LlH+swGpEhYACvV9x5muOUPEanyD3JEgv7bfGlZDh24cmGv9YFS576+rsyF8Bf8r9nPmH9EB+ebfd61eBhMo8TWUOtCwnOGrCHoHVwGqV6VqasCxrTLC74TKMC9W6gp5IdqefD5ldNGl3s3abdfLGCxZD+doLgiHcndm8SeTlbeTcbhnYRtwybyWPHtUKxhMxM7TwnKPqoqlcPb8M66xh6K0romyp1WmM/ZkDSAe5RE/x22SJUQcpTnw5s1Z5pVBJZZeCW1qitm384hrcuEZkAuLiAFV/ZofIAzm4aqfY+BtXgFPZxRONfQcCFi00RTEUONDrKnS/jnQ5ju7UbJu3/w62JoXy4xmZi8oI48ZU2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/03 11:24), Barry Song wrote:
[..]
> > I suppose compaction will be beneficial after a huge app swap-in, e.g.
> > bringing back a web browser with (usual) million tabs.  Or after a huge
> > app kill/termination, if the app had swap presence.  Both of these
> > release memory from zsmalloc and create fragmentation, so we might
> > benefit from doing a de-fragmentation.
> 
> Right. I had Nanzhe(Cc-ed) test this patch on Pixel 6 phones by repeatedly
> launching apps in a loop. We observed some negative results with
> this patch in the absence of proactive compaction.
> 
> Nanzhe collected the time series of (mem_used_total - compr_data_size).
> Without the patch, the median was 32 MB. With the patch, it increased
> to 182 MB, peaking at 622 MB.
> 
> The median memory overhead due to fragmentation increased from
> 2.5% without the patch to 16.87% with the patch.

Hmm that's a high number...

> So it seems that while mid-swap compaction is undesirable from a
> performance perspective, it does help reduce the memory footprint
> on phones.

A bit of problem is that you need memory pressure to trigger compaction.
On a device, which does proactive per-app swap outs w/o hitting memory
pressure, the fragmentation footprint just sits there (and maybe even
grows).

I wonder if we should consider some sort of a background compaction
triggered by zram instead of shrinker callback.  E.g. when zram observes
that mem_used_total to compr_data_size ration goes above some run-time
configurable threshold (e.g. 5%).

