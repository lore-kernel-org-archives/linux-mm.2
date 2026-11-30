Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E203A606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 20:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7vEN0Pm
Received: by kanga.kvack.org (Postfix)
	id 022F16B05B4; Mon, 30 Nov 2026 15:00:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3BC16B05B5; Mon, 30 Nov 2026 15:00:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E51776B05B6; Mon, 30 Nov 2026 15:00:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B891A6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:00:25 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3ABA0A0C26
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:00:25 +0000 (UTC)
X-FDA: 85492852410.18.A8B4B7F
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	by imf01.hostedemail.com (Postfix) with ESMTP id 50EC540006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:00:23 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q7vEN0Pm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of shaikhkamal2012@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=shaikhkamal2012@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796068823;
	b=wTdYC72s3c7PAvfKiMwruYq+khT4gKIApHvka7732L5zTEd9zXmTm7Mh2vpqNMwZMuL0aF
	VFyVuoPkhBtl/OSimy5pXPh5S/qk0LMfy3pSDZmhsb2OtjlIGtxUaFPB5nn2RKa3Y8GCQv
	ofxYlRahjnw22/K/Q5PvlokRMReqNQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796068823;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x/2jyYaRj+IB7Olc3HMooLDmYcBI6yiZNNi3XjXMobw=;
	b=BIo/lTbkGrJscbPMS8q4Th8cv2wIsm7n+I6pBzR+hp+F1YRiHRjMRm8aVrfaCY6sfQYx31
	MHbSkPOnbjFbOHgn2bf/tGWJvKvUlVeYwNVRthPUU8bMIoUQ1RU6+4sLU9qjldiO22Dy6r
	+Gh9i36PB4ceBG4BsSFUa2hcSKKgEl0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q7vEN0Pm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of shaikhkamal2012@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=shaikhkamal2012@gmail.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5b910c838so853620c88.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068822; x=1796673622; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x/2jyYaRj+IB7Olc3HMooLDmYcBI6yiZNNi3XjXMobw=;
        b=q7vEN0Pm+qfi6DAST9m+jPsIzo52BzJhGHoSfVAG1lDLx1J3AT6/mxCPX1eg7tpSXu
         zpb2BET2QLnUi2UZSMoWnC76ORw6HqsGdTadpSUWako6cBrxh4tElzc/Fiz986AJtHsZ
         2sEOUknBbp0lb2i19y9rBE70QY5/vGIcnlZfI0Y2YYiia1VLdXUFiKoCmP+U9Qw/6C6n
         G3MqOUrevv8JoiinxOkGPPCqtlc3lJiKlCxzgh24McNioAnbTqnzwww4XkjDFdrLukmy
         7jtbXq65Oc/COmOht7Wvh5GEj56SYc3dhN9es2aiMnwD95h9vSkomzdZj3LUg7hEidV1
         iM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068822; x=1796673622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/2jyYaRj+IB7Olc3HMooLDmYcBI6yiZNNi3XjXMobw=;
        b=XmkyAVyYOBrwdcf+NpDN4HfE8eIXynTxEBzydrY43/ZDx9MUSzXUxDGvbdlz7cTnLw
         KtZweHVTA5Vy+EQbYEhD8BPv6xmry6+3nuGFP4LxhLTDoolgr7OpRq7uIgC56DaHGDp5
         SI97pPTmIKdSGIhVDzAVbutTME7pVzrhkb7a6Yy8FJTFwCkCBG9LxXdYjGyQoMe2Hz+N
         qw5te/t1xdp6+4faFlXNPZQmZKbiNBIwDlahTgtZzCJ4bnD8ximhQjGdS0Ms/j6DSWjT
         Y13td/P0EHqFYINqwt0aNgpnPt+aNOSkGxaGmxvpaehKJy7w6RYU/VgKP8OVdIov7vpc
         pQVQ==
X-Forwarded-Encrypted: i=1; AL+hErGp3LltU9Zdj+11NIv+Jpg0essRjHYin9SxtjJ58WNUmdcijk0pNYKnWoGkAv3vFz6ZF3lyrhzaMQ==@kvack.org
X-Gm-Message-State: APuU4Z+3xElYdMkPWOvOTSIPmYWLlchOlAGNVFdLAetOZlp8jjnV1BD+
	KWW5ZRtUQQlNu36WFGsJKkxUL7YOdJ44ZLTR5KEm8UEoh7kr+PSYIjjQ
X-Gm-Gg: AZFdTZfD/yf4xOmOYoy8HSbmh+r0zEV8YaEluGpGGy7KzHJlvaboriKJ/4to7bOfy7m
	DS7tRRToH0+mshBUqz03kN7W/cnGdDn75160JkELg3MtlDfBW7YZBeZMi11avSseKTLuHqepADH
	uS19VrutidOZdVQct71/z+matj0nrWcTqHRfr4xUNqZILeaAWCgTQDay9ckGc0Dx515uSsO8gWb
	zUoqR1EB2NTf/79mfz36onFD+tQsBlgxYoE37AYS6ib4P6HcEeni1IVl8KkcbexxUve3SBfkrB8
	AuLswNETvqdsX1BhReIqinJMq6I0keq3+UYTmxF+PSbxKgDwE0up3/s6O8yEerJ1ukvmDRo81kn
	zsi/emyyVhzyCTUY4lsjCwOYgHeU8lyBJJp/ztkMqdHsIkYRzE6TTBj/lNHx6chClsULfjNBhqx
	mnc7e8+8XM/SUCh8fQaxnSEevtfMvzk/n+XydTMwu8mJAHUjU8MClvzLJCboK/ZEXaE0FBQnS4B
	xvDiU47RugWVnObpQ7B4pdxHzQcp7tEQ1FP5gPJkZX7xngFt6TYf2zOXFbGRCRuhpADe+8ztL7l
	MRnsnYvJbNVdliv+QjqphIjFqcNuq6WgULg=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr25753341c88.16.1796068821479;
        Mon, 30 Nov 2026 12:00:21 -0800 (PST)
Received: from localhost ([2409:4071:4e9b:468:fff3:802a:1894:6274])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm74666009c88.0.2026.11.30.12.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:00:20 -0800 (PST)
Date: Tue, 1 Dec 2026 01:30:16 +0530
From: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Breno Leitao <leitao@debian.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Kiryl Shutsemau <kas@kernel.org>, Harry Yoo <harry@kernel.org>
Subject: Re: [RFC PATCH 0/5] cxl, mm: Keep device-reported poison out of the
 page allocator
Message-ID: <aw3V0ComgMyGq61F@acer-nitro-anv15-41>
References: <20261010162017.62506-1-shaikhkamal2012@gmail.com>
 <20261016214206.1dc8484a@jic23-hlaptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261016214206.1dc8484a@jic23-hlaptop>
X-Stat-Signature: 4xpkhfiy1y71nwpwtftemwpbfax9ox56
X-Rspamd-Queue-Id: 50EC540006
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796068823-41879
X-HE-Meta: U2FsdGVkX19/b615Kb5jpXRtacPXu2rsAzObep9BrAMBCwD+bnNOcsP0qjyaNTReXR6Yibr7AzY6v48s8vE3iSLO9GRM8QwUwRRjD0f/C8jrzuo401yu/8Kdo/UxFCodoLmux/EKfVq4IXNexED/fkIi8JqU7c53pe1wrQNRwUNoNKKLZ1xuzBf4m2qou6aHvCPr4QiewMQHWs6aspFn3te6t1wVTdf4ZFoIwrdAIy5lFasctVRA/mSBV18xlwvHf2HKy//CxpDDesjESfSZu+o8GroV+rWEsX9MSYmXTsg8fuMzTAEE13nksvFJSExvGrwXl6t/h8KrjIdW8CXbLAbdT+CVaK1IvZXDka567PiPLFUFha/z8sCfzC2Q2nx2xJlhEfL9wlDZO6i0zhS0sW9+j97u6s72Q5BhxSOghFKkemOLqCGgXbQllWTA0zhCcv9SKviETr0cck2mTijChWfhNSOcBFxVmuEsxgs7ftHDt55BXq0oBy7ICsoVcNNGdKL3t1bwBAbk9OYf+TKvXIdPI3LRW6A8M9AyQImmMiGl5CqT+YFUrnYoJDWU9GA5P+VHk/Nc7U1xXotCUtMvwvknuCy1tqIyYFz6VMf4xrAbwR/jjRvMsz9GhXjrWLm8/GISzn3ZgIeBXdv7tl/zLCSV3csA5ylgonPHkDe8K+H/F6JwDwUjj9Kc+3Q0do0VM43gDYnWzlAD8fR8DSqM2eYSQsXr3SgQGDk3Mpwnv+QvKN2S3SiTNoO1G6riS5WzJGTAP1kBxQ6DHCGwSsNZWb6U/pIky7LUlFjKGMwI0Kh10hJDEzB91Ra+/biAyoQKcZs4rtcwVhlbt6T6O7F6CtnFCGAzRJ0kph80dGbKfSrDJ/xPwYa+DxRuOhbhT5Eo83stcR4XyUgPNnI6CHYDVGIkxbRjOb38BAO8H5gq6ZRnnlhdSyC3EZwnGNtNkc002/OTyuNoi9kPhgpddSJ
 vDDQOPD6
 vq5o47i9N5nbq5VaECHG+b7uE9MnOzMa6Q6yrmmZ/0VfVuGDOyMkOy0DyqKDz8Yt363p/IoRSASCFQSvkvz6bBcm1Fp4dQ65LiutGBvWiRzI7y7KqUw2tqM+dJpjXn5yx3nAx2yLLUp9xBd0OtjtLSvqnwpVaw10hP2w/MSfbvg45ke6zHuMMqCRgX+jp7uNugymeii3vMZUp7lRJqoaetfBlyZLo3dPvhIFcA1kFmbR4Sh7LmPxBDEe8mcIZfEA+epatBYb+zzwOFrJ+tyAmICgFsq+0N4DsdfM2vFlG2GgRsNZG7L2VfFLTewbHsjLzyBPnDunwjHJuWbnkrf45ePRNoSZPIrJ4Cm7gInQneBdWnrs1fTMGIv6GFX9IpBjEH5BjKLAH/wppvucwQTQDkBI3VAaYE11VPqdkNR+aDz7qkNXCHeDIZo28gxVHKgb4uJceA/juLm623StxXUYaEY5WPRrd7XQGm/fte5uus5E4BedE7Ayq7m+8KvMiLGmoJ89oDYnTOypxVWHCsqtSxDjeCllJ15HRHVHcJ18UTnB6aCBkPyQ4mit/Ie6Aeei6EpDgEMztZT4mPn4Sr5NCmiHQbQxmcsi+Ym8ejhUwAW4hDRKc+Jois4BZEvhn+ZqJJbgkwBpyktcx+2gBQamfoiQkV+ScevYMMhKLbNxJBbpGyhCmxphD6DGnEdJz2Y6US2OPfllim8Ygux2ZQfBWCPWfe0RxkX2f7dIGBMT/BdJbZ2XKZ1k4x7WQWNwmmUkBquvuuWwUbu1QAZ49m3+Gt9WFZFS0yvzSz3Zut7RiOApIOD4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 16, 2026 at 09:42:06PM +0100, Jonathan Cameron wrote:
> On Sat, 10 Oct 2026 21:50:08 +0530
> Shaikh Kamaluddin <shaikhkamal2012@gmail.com> wrote:
> 
> > A CXL memory device keeps its own poison list: the DPAs it knows to be
> > bad. The list lives on the device, so it survives a host reboot, a power
> > cycle, and moving the device to another host.
> 
> That is a bit too general + needs backing with specific spec references.
> I'm not sure for instance if there are any guarantees around poison
> lists for volatile as some errors detected by local ECC will be intermittent
> anyway.
> 
> I may have forgotten it but I don't recall the CXL spec talking at all
> about any long term tracking of errors in volatile memory across power
> cycles.  There are interfaces to test memory to detect stuck bits but
> I don't think there is any requirement to run them at device boot (and
> we haven't enabled them in linux yet as on demand things).
>

Hi Jonathan,


Agreed; I conflated the device's poison list with persistence of its
records. CXL 4.0 Section 8.2.10.9.4.1 requires Get Poison List to return
currently known poisoned locations. Its reference to volatile and
persistent partitions concerns the DPA range being queried; it does
not guarantee that poison records survive a power cycle.

For v2, I will say that the series queries each participating decoder
at region probe and withholds pages covered by records returned then.
I will remove the claims about survival across power cycles and device
migration.

> 
> > 
> > Linux reads that list only when user space writes trigger_poison_list.
> > Nothing reads it when a region is assembled, so with a device that
> > already has poison:
> > 
> >   1. the RAM region is assembled and dax/kmem onlines it;
> >   2. every frame enters the buddy allocator, including the ones the
> >      device would have named had anyone asked;
> >   3. a task is handed one and reads it: machine check, memory_failure(),
> >      SIGBUS.
> > 
> > This series reads the poison list at region probe, before the range is
> > onlined, and keeps the frames it covers out of the allocator. Nothing is
> > unmapped or signalled, and no runtime path changes: the frames never
> > enter the allocator, so this is not forwarding latent poison to
> > memory_failure().
> > 
> > Dependency
> > ==========
> > 
> > This is built on Breno Leitao's hwpoison series [1], which keeps frames
> > poisoned before a kexec out of the next kernel's allocator. The approach
> > here, withholding frames as they are onlined rather than taking them
> > back out later, follows [1]. [1] hooks __free_pages_core(), splits a
> > block around its bad frames, and marks them with hwpoison_boot_page().
> > Patch 4 adds a second source to that hook.
> > 
> > The two cover different cases. [1] records frames in a bitmap spanning
> > the RAM the EFI memory map describes. Memory hot-added after boot sits
> > outside it, and CXL region memory is hot-added after boot. [1] also
> > carries its record across kexec only, while the device's list survives
> > reboot and migration.
> 
> The CXL region - may be hot added after boot.  Whilst I like that model,
> on many existing systems the CXL subsystem is just identifying what
> was already there.
>

Agreed. If firmware marks the range EFI_MEMORY_SP, the CXL driver
assembles the region and dax/kmem adds it, so it goes through this path.
If firmware hands it over as normal RAM, it is already online before the
driver can read the list, and this series doesn't cover that. v2 will say
so.

> > 
> > Applies on next-20260908 plus [1] v5. The num_poisoned_pages_inc()
> > change agreed for v6 [2] does not touch these patches. Patches 1, 2 and
> > 5 touch only drivers/cxl; patches 3 and 4 touch mm.
> > 
> > Design
> > ======
> > 
> > Which records are withheld. A corrected error never reaches the poison
> > list, so every record is uncorrectable. Only records with source
> > Internal, a failure of the device's own media, are withheld. External
> > poison was written by the host into healthy media and a rewrite recovers
> > it; Injected poison comes from the Inject Poison test command. Withholding
> > either would make a recoverable state permanent.
> 
> At best a detection of an ECC error in local media is a hint that it
> might not be cleared by a suitable full cache line write.
> 

Agreed. I overstated what Source=Internal means: it identifies the
origin of the poison, not a permanently failed location. This RFC
withholds a currently reported poisoned page before onlining, but
does not test whether a full cache-line write can recover it.

I will correct that description in v2. Recovering such a frame (write a
full cache line, read it back, and if the data is intact give the frame
to the allocator again) would be a separate follow-up, not part of this
series. Is that acceptable, or do you want it in this series?

> > 
> > No host-side storage. The device is the source of truth and is re-read
> > on every probe. When a location is repaired (sPPR, sparing, hPPR) the
> 
> It might well be repaired just fine by a host write assuming the CPU
> arch supports clearing poison that way. Ideally we'd poke it some to 
> find out whether it is recoverable.
> 

Agreed. A full cache-line write may also repair the location, if the CPU
architecture supports clearing poison that way. The cover letter lists
only sPPR, sparing and hPPR as ways a location gets repaired, so I will
correct that in v2.

This RFC does not do that write or check whether the location recovers.
Trying the write and reading the location back is the follow-up I
mentioned in my reply above.

> > device drops it from the list, and the next probe onlines the frame
> > again. A record persisted by the host could not learn about the repair.
> > 
> > Volatile ranges. CXL r3.2 8.2.9.8.4.1:
> > 
> >   If the device does not support poison list for volatile ranges and any
> >   location in the requested list maps to volatile, the device shall
> >   return Invalid Physical Address.
> > 
> > A device that returns it, or that has no Get Poison List at all, is
> > onlined as today with nothing withheld. This is also the reason for the
> > RAM -EFAULT tolerance poison_by_decoder() has carried, without a comment,
> > since f0832a586396 ("cxl/region: Provide region info to the cxl_poison
> > trace event").
> > 
> > Incomplete lists. If the device reports overflow, the host stops at
> > max_errors with more records pending, or a media scan is in progress,
> > region probe fails rather than onlining on a partial list.
> 
> This bit needs shout more about as you just stopped region probe
> on regions that previously probed (but would potentially return poison
> on some memory).  I'd put a Note: Will stop regions probing if poison list
> has overflowed. right at the top of this cover letter. 
> 
> I'm not necessarily against this. I need to think a bit more on the impacts.
> 
> Certainly an interesting patch set.
>

Agreed. This changes probe behavior for regions that probed before, and
I buried it in the Design section. v2 will have this note near the top of
the cover letter:

    Note: A RAM region that previously probed may now fail to probe
    if Get Poison List reports overflow or the records cannot be
    retrieved in full.

Thanks for the review.


> > prerequisite-patch-id: a23fe88ab4529b6a6669a991e15cf1631311391c
> > prerequisite-patch-id: 111c69880ed0e148cdda285896c006e8d1fc98a8
> 

