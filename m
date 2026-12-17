Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34DA0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtyYsuvx
Received: by kanga.kvack.org (Postfix)
	id 40A866B05CA; Thu, 17 Dec 2026 09:18:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E1896B05CB; Thu, 17 Dec 2026 09:18:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F7EF6B05CC; Thu, 17 Dec 2026 09:18:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0663C6B05CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:18:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8858DA77D2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:18:53 +0000 (UTC)
X-FDA: 85553681346.12.5D0C43E
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	by imf14.hostedemail.com (Postfix) with ESMTP id A56BB100012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:18:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mtyYsuvx;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.173 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797517131;
	b=vCUynaxfxnY9CTGgnrkPWcH1jSbaUBbj2kiHwRywvJEHqA9KqiEm4Z1itAmfgabdeCwWTL
	rwceo1c+pg+SoIivR8xjspbniCZIRfrBfcw0mAeLHO2I4yQJJB3j2+3sCoAXFJ8w7OO7qc
	mD6mYraW4uziAMs5XhxbQtqp98YhRQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8+MRWrFYwZMbOTJaguk1vXYMak5/wG8FSvWOArZlEVQ=;
	b=Mab2NlceXqHuRyo1MP0hQEEnMhfm/GemxiGiFfrNICXu0pQ5QJj1nctoJSTO2WgnZlzuuK
	hH85fmWjWyBmtEQ/9aFfhuwvGMk5IaZaCoFWxFwpe8dTrqqpAONT7kC6t01wFUaoQMMFDH
	4XzwWKvTOVeFQeKFaGBbgxQuCMjRx1k=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mtyYsuvx;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.173 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b067cc4bdso112809985a.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517131; x=1798121931; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+MRWrFYwZMbOTJaguk1vXYMak5/wG8FSvWOArZlEVQ=;
        b=mtyYsuvxdqOMCfuEDZohk8Reus8+hKCt20P6MYF7VFXZt2mWik6g84MupgUIu9XusG
         CQZCzvkL3aFJ3qI39808oGXzAKn1/zpgD5/PW1hFrYnVdwomtdmtW1kQJtYdMHE+Sx87
         cM5r+ptb3DpWjx+u9Oiv7fPdHzRYTGJH5ZTZOZV+IRK6aYzxqcMU2LJGy+r0sfNe5lZ+
         XVKAgokiare+IKJr9bOZKi28OHzwk+/zxcXNnEBVi4ybq6K9KyfKOnAEJcyOB/zAd1V0
         Dx49V2F5AqL14FOnQMPc6uZjKn9Zeu9iEC9GgNh74hPwsmNtl+URgfMegkoZ9K1PEVS9
         QT9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517131; x=1798121931;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+MRWrFYwZMbOTJaguk1vXYMak5/wG8FSvWOArZlEVQ=;
        b=d91LOKjVcYiv9M/N+5Gyz+1tH7QxavWawVIM8R7MIMppVmgwV0gCoIpgLOBHvYbJ4I
         rm25ZErEBenmqthCf8Tdrm42wFNgW7/oYQiFF5c41VrJFCd+Bd+0udsD6W0/oQ4vg7tI
         SACkZAhR75V+aCgeL7MQIHtOFQ10lXEYzPrpTc9N8t19QmX2ZWdhhUgU4JqhatPyWAyz
         2juHl0nh4CezET5zOfVzOmCEt6xyxZX6q3j7kx3jpwkXSJjybW9ss6S28FSOMdnxiTAF
         fawG5xwymi0DVmZqCcuaSgYON0VaY484iE2F7hCka2Q6kExcUvf4Bv9DHBUizQd8YKdh
         M5GA==
X-Forwarded-Encrypted: i=1; AL+hErFwoBuB9yYkp35K0T/LEPJcZ2bL2WDZJXdkFlDC+KkyvEDcxeZ2VxRdWU0p109huoNk+SmhgMMHjw==@kvack.org
X-Gm-Message-State: AB4q+uFRqw8lNMf9Rh986RC0y4DWagZ9TsJ7EwVE3E6FwS2ihjTWZdKc
	bMCigWzyeFqScGmmTNp8g5ajdcGgAuzpMGo1X0fxDw9Y4UDbcYtnpvh6
X-Gm-Gg: AZFdTZf3aEQBPx2BOj5mgPboE/xl8T5V6LZgi8gmsi4ii5MmwOQMpmLUgSMBXaTq8g2
	0Vp1cWEG0GDH96OdkoA84DHlN5isNxFptYLJP/0t/r88qAisYpxXWSHSSNCAIbcF/ywgfH8zcdW
	t+k0TGb6tUiqTL3WIX7HjmXYCq+eRWZJFPySWI9f9MxrhNe6UiHEJksz0GR4BrT4r9/1fOVPkXt
	iXrWJHy32ErMsZ5fpf7Gc1lHTSeb7Xm+z56JvxPSU3yQDCKxAtppG5NpX6x4QsQbXULIfpA9I3s
	j7PbKwvZ+Plfzn50lEFjzNm//T5EPOKIODDDyBemNVxsT4L3dY9bbViAPgu5s7zgHapOpvT1Yec
	lbw4mJwBwAKnd+6OwCF1D0l+Ef4lo2pz1JhJHdZDjrfAOTOf8L/E4k3Qoq1OGdK3iNDi5p8UVHK
	b0oz0U0ey5wktlpYhO1s73mRO/hzBXYUoxD+DQkMobZRV+UajDPgr69IS5mCljKXYecjWmswaNK
	yoUQVhwJb/vwuN/59wGZhga3j8Oyj51m9A6QU+cpvaIYtcDd+LYPMuOw3mHjeaRDJ5DKWtk7gpj
	ai05zhI3GitGxA0glVVDPRRn9NdgLtVCxFP7KvBnLsHacfVe6G+T04CKVYU5h6EJty+H0OF7PHF
	1Zw1+GQ==
X-Received: by 2002:a05:620a:4488:b0:945:f0ca:436a with SMTP id af79cd13be357-94f0f328103mr336853385a.2.1797517130645;
        Thu, 17 Dec 2026 06:18:50 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:15::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94eca22d545sm176298185a.9.2026.12.17.06.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:18:50 -0800 (PST)
Date: Thu, 17 Dec 2026 06:18:49 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: Harry Yoo <harry@kernel.org>, nh-open-source@amazon.com, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Huang Ying <ying.huang@linux.alibaba.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Message-ID: <20261217140350.500509-15-joshua.hahnjy@gmail.com>
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
 <20261209223838.90502-1-epetron@amazon.de>
 <20261210100239.3155944-11-joshua.hahnjy@gmail.com>
 <20261217074250.95572-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217074250.95572-1-epetron@amazon.de>
X-Stat-Signature: rnireec664gjmws5sb71cy1f3e86cfbn
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A56BB100012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797517131-71015
X-HE-Meta: U2FsdGVkX18uCkyOwPp5qENa+T3KSN4/lZmwFvIibLKxUf/kNQpUXgdq0Nzb/QEZVivnrBgPtKdElLX3y1cQ5855yO3l+x7Q/ixEpHp8J0bRkW9qekSfUJSC7A1pmYFfeMzZoAo2BlvZ3kec3C3U2Xt8+I6Z7+XxQ8NLyb8MF5Z2KP25kulpZOfyB4VweDp8sRfXpy6Y3szKqZRvKmUcMwjUNyAjy9/Ek1DxtkhqgXKK7esTzGCvlci/s8A/SULkThiafknmNlkP5F1o/26yPa5rn2jpNSf4AAAUVw8nBoPxhihONz9wY+oeA93SDRDjgTZjVkj67b0rLDvcSv5GVQ/IM80J7YlXebT0vJCvq+bnyaXkjULesaPu/XjzwOhO13ht6QOJiR64U5nQAXl4rhY/diVmfyHIoJK2DLMGhbUynXaXO+ARVBGbQ8i2rhhAdPHOupJ7x+7LwA0doCpYNugG0kLDT0PWq5xwf5ZKh5+uTiNpsHBTbfqkt7Kk3nzoS4l8HZ45zAolOYMVOMmlE6A59LBPgncUni/OA/f6P7hI7fFJpBKyIXCvSpGgitsQDzXtL8nybTrL0sSMr8o8rCyc5x0r3U0LYlnlGI1jFVStRJ7tFoeWqiaQ41sSfa629efT2kw6M+G8JLDQSwEr0cdp8hzeAt/IzfZTmvln8VGXgsVLJFOxs90elUISBca7hwKko72bZdUVeaF3ZLhFDat0S33F1aFDyDz/OSOgGvDVZZJMOJNzKDGe7RvaMOAxzPgGI+624UFjrjTN1L/6CNH2ho0SIcxu0h1l/FoqFteispsHMMCMD6hpybYdNPx+wwgQBYWegCO2LVldd4/D80kYasDOtb1mlQjdMA8qorZXD/BbzqfoiLkzFWJqjvJSNKzijLr6XIS/2VbDT7hXezdTzZHc5UjhHS6jzvr+X6UMAGRZmpqON38ERJS7JGrfcuXHkI5J25/yo3npABo
 rLr6zwT9
 ggdJIkTwlc4IRuUukqVVqthYEzObHVS8FDQ2ad53m0U5XFhaSgFF/PP/zDU+tMW4z/ifp3blwLAjoP/WszycubzMbDYvOoage7ijCbZR3O5k3WiIftX1x9oP/NYweyhXC8xNhVTZYK8qeZqHfT6tjQHPQMJWvPEqoXWZJvT1s8DcQzK0LuyGyZWNH+0TFMggBz8EMArYnCYL/DyT4QtYWjCghiYj+PXb15S5p37cJUySrMf/jC9TJ9Zp/YPrPj5ZR8hHe2I0YTm/bswGyhVF9s5iZxv8oQbZKK0ezm6dCfMjlLuEG7vWX+8bXV9JEaPW3dlkG4PRl9Le0tyI/fSVZkHJKkV2KoO/vSMfbKbb9oLAFuabq5SRtesC9IbyWvBAvOXi5a00Nnri3mJeXhATc8I6a6Z7ajwwASWX5UU9DDmJR7sStvIy5PIq8E21QgDXwzaJ3NlEnq5tnlLVXYj7qxfuaExcX+Ic94QHr4oXc5sTFpBATognDPIGSapd0LIXA9IhhWA/ntUUmmxU08G/aF9/TliwefVjW6SWH2ST0WMuI+9qbDq/wu3oTJFPncWSBIPz7rpXHR+AqaAcbW8it60Cig/kGeu7l9Ty3QHCgtaq3fpFRgP9CQJSEnz87V8QZDIxfk4FaDZ61jXnuYxw7b0BKhab+/3Spuw6zIkZj2LkrSucLtEpRLRrDSdooJCOEwsBfxveDJnzjzIewCUOf+JwnZTr+8ElorO8ln89LxPxbzFx7JXfPlKfZw33ODzljf9qVySzTrJPvwZWWzkou6/w0NHZ9TQ5Lw5iXjdcj54lk0QjzThBJyrZXDRvKCPxJkmMY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:42:50AM +0000, Evangelos Petrongonas wrote:
> Hi Joshua, Harry,
> 
> Sorry for the late reply, I was on vacation.

Hi Evangelos, no need to apologize! 

> On Thu, Dec 10, 2026 at 02:08:32AM -0800, Joshua Hahn wrote:
> > I see. Please excuse my ignorance on how LUO works, but I must say I'm
> > pretty surprised that (1) 50 ms is possible and (2) of all the things in
> > the boot process, we are spending 6ms in CPU onlining. For the figure
> > that you noted in the original patch (6.9ms --> 5.9ms) is this on a
> > normal boot, or is this for a LUO boot? Just want to make sure that the
> > 1ms saved does indeed apply in the LUO case as well.
> 
> We are not at 50 ms yet. Pasha reports that figure per hop from
> prototypes of the Caretaker approach [1], but the RFC itself is a design
> without patches. In that design the guests keep running on their
> preserved CPUs in a small Linux instance while the host kexecs. The
> kexec and the boot of the new kernel then happen outside the blackout.
> What stays inside is handing the guest CPUs back to the new kernel,
> which has to online them.
> 
> The 6.9 ms is the cacheinfo callback alone. On the 193-CPU host the
> whole pass of onlining 192 CPUs takes about 82 ms today [2], so
> onlining by itself is above the budget. The RFC relies on parallel CPU
> hotplug to bring that down, and that has not been posted yet either.
> Until then the ONLINE callbacks run one CPU after the other, each
> callback pays its cost 192 times, and 1 ms is 2% of a 50 ms budget. So
> onlined one by one after the new kernel has booted, so

Hmm, I see. 

> cacheinfo_cpu_online() runs for each of them and walks the siblings
> that are already online.
> 
> > Why would "writen under pcp->lock" be wrong? That still is true,
> > right? : -) It's the lockless test that I was a little bit conerned
> > with.
> 
> You are right, every write is under the lock. My worry was that the
> new comment would read as permission to test any bit without the lock.
> That does not hold for PCPF_PREV_FREE_HIGH_ORDER, but it was a weak
> argument.
> 
> Sashiko is also right that my READ_ONCE() races with the plain
> read-modify-writes of pcp->flags in the free path [3]. KCSAN does not
> report it today, because mm/Makefile turns it off for page_alloc.o.
> With KCSAN turned on for that file and a thread that calls
> setup_pcp_cacheinfo() in a loop, I get reports between
> free_frozen_page_commit() and setup_pcp_cacheinfo().

Thanks for verifying.

> If we still think that the patch could offer some benefits without
> making the code worse, I see two ways to move forward with it.
> 
> 1. Keep the bit in pcp->flags, as Sashiko suggests. The writes in
>    free_frozen_page_commit() get WRITE_ONCE() and the comment says
>    that the flags are written under pcp->lock. This is the smaller
>    change, but this one bit can still be tested without the lock.

I'm afraid that aside from the correctness concern that Sashiko raised,
the real concern was regarding the additional complexity that would be
added, and we were trying to weigh it against the potential gain to be
had.

> 2. Take PCPF_FREE_HIGH_BATCH out of pcp->flags and make it a bool of
>    its own, handled like pcp->batch, pcp->high_min and pcp->high_max.
>    zone_pcp_update_cacheinfo() updates it with WRITE_ONCE() and
>    without pcp->lock, and free_frozen_page_commit() reads it with
>    READ_ONCE(). pcp->flags then holds only state of the free path and
>    its comment stays true. The cost is a new field, which feels like an
>    overkill.

Indeed this seems a bit overkill : -)

> Which one seems better to you?

I think if we have a better idea of what this is saving today (instead
of for an unpublished RFC code) it would be easier to weigh the cost.
I'll let Harry chime in too, if he has any thoughts.

Thanks, I hope you have a great day!
Joshua

> Best regards,
> Evangelos
> 
> [1] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
> [2] https://lore.kernel.org/all/20261210103526.27255-1-epetron@amazon.de/
> [3] https://lore.kernel.org/all/sashiko-outbox-261234@kernel.org/
> 

