Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC63D606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FiebUtIr
Received: by kanga.kvack.org (Postfix)
	id 5ECC96B05B3; Tue,  8 Dec 2026 03:31:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59D8B6B05B4; Tue,  8 Dec 2026 03:31:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B3746B05B5; Tue,  8 Dec 2026 03:31:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27E0F6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:31:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 36B7880BC3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:31:22 +0000 (UTC)
X-FDA: 85520146404.08.CBAE209
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5974A40010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:31:20 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=FiebUtIr;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796718680;
	b=W8+Wa2c20Lnj7P3MpvT8yWUunLDwcnjGifyrsvENbafbmRcJbfj12i1Zql8mxIJLkTf4gz
	M/6LhG23zqON5Qo48tFqcoDpnQGanfL3x2Jt/jEjjCAqy0mRzmQZEiXTUwoDeMdFCbG9fJ
	Fc/Ge8d/k+p9E79ndBIshnnL1Aa1YpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796718680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9RtZLeydmEjSqThcrXCvMH9/7AHBJC993G7oKN4BGCA=;
	b=uzZbVhSgfXnpROTTFXoYaF3vIGUrcSvRTXB5uLNATTSlpL9I0L8SjrXOVspt+JZKagk+MK
	WaP7OEZS8OkDt5Y1mEzyOruS3JgguP30dSmpC8UemgApZ8m+IAz2YIGxQXLZxGaJl/dTky
	bjpkSI6qdT93nz6RPry68plXPs0919U=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=FiebUtIr;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 810074077A;
	Tue,  8 Dec 2026 08:31:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3905D1F00A04;
	Tue,  8 Dec 2026 08:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796718679;
	bh=9RtZLeydmEjSqThcrXCvMH9/7AHBJC993G7oKN4BGCA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FiebUtIr2D++2MaWXCZ4g2JK+iE7NE3JgdeWyug1V/iqTzvVnUHc7JVEXMvjjT/xB
	 I7CmQCAMEVdV5CW/i4hz3aQKHhg9bqJyK7kn9OVCgdvyXGytphjsAjV3HIduIZlRov
	 NAkI+EZpw8+voEKUxaIftTtlvKZv2gDUUQqY5VeM=
Date: Tue, 8 Dec 2026 00:31:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Egor Shalashnov <shalasheg@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, dennis@kernel.org,
 tj@kernel.org, cl@gentwo.org
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
Message-Id: <20261208003118.2036bac57aa860b82be37db1@linux-foundation.org>
In-Reply-To: <df5c7ad4-c2e8-4c2d-9198-e3c9ff8a99dc@gmail.com>
References: <20261207001028.523644-1-shalasheg@gmail.com>
	<20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
	<df5c7ad4-c2e8-4c2d-9198-e3c9ff8a99dc@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 5974A40010
X-Stat-Signature: qyrig3aafqjfeaad3ydeyw343whshrwc
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796718680-815824
X-HE-Meta: U2FsdGVkX1+NRi0A8Cf6CE/Udn2EBVdAvvbx9k+LVLqpNOVG9nO7KJbZHTyXFWEqqS7sOodKG7l8Ly3a12RsdoMyS//r+iXIlThL557ceqIUNCxerT38SkDF9U5Vn/Z1osmRELVajMHooSZL8OsC+XqgkQMphYN3zB/+xsCpVODFAVxiz/XfWSGaLZL9/dUrbUMi2bkMtedpF1JHgPQy3T62XQ3iGilSv+elReHCdK2fIKiH8jJZ+3lVy76wfOYyvJX4tvpF4g5n8ZUibv0cfgi1+NQuTXgLmiCXSU8jVh9H+G1GYGSnsoEdMV7aKC2SgIG2kUHhP+vZKTsE3qLITuKC/Kbb9fBWu7/F4siyF+sM2EXX7yLLdNwQ+jlKbO9iKfLVyCABIxIJPvK4gwh90dLzW2eURlPtD2JntfSCf8p1xUME47fEWGvJDr8mmk2peA6YHtt0X68HfaQKMa/s9Og6UGZJfSjomLfpNaNNSiyQYUbiRc4GRIjfA/NqyzAqB0o2lj9ERDzbzMBXiHuK+MpbGbzW//mDquYbzUUEQd3wYVzv4+zeeS/JvCXs8ygHw9LRjP9APtY6uR302ZktyI6XS+xFTXXX7MMLWfQ3v8t+kH23TXWHFGDA1YgNGCOO13PIRcCYsB7DPGAMib0xFgjfrYYFortRtVRybPIB6aR3ycfncsBQ/MBqqbk8nFOXXY/UVRyfjv7f1lMAUhydWmK2fOgkNTRZdFJgEsIIrvolMwFUufNu7kzRstbacU/oNs7a3BbxvX/iP2IhIJQobRsRiNXmFGKq01a/Lf+3HMgYOJ/AcuqkBcYs1YgFCBz5i62a3fuhvm0fJljwwx8TApzG3m6BVe+/Lte1C3brlW+soONOdn82RONVtQjquAN84qG4rQ0m3wWJ7yTPocrUGRtrrEefr4PGTix9SCElwBmzhEqKn2MBoIfChC1v4HqxZbvdGLh1o2FXJEyE7o1
 Zn4LzOev
 3oN6eiExskbX7+uFu1l/x1B0ewHjJA3NxD5WxQp8eoyLJcIXRLU4WzQBvapE5TdE3bv8lII8DglbhOAlhnAwUzYtafu3/wB9XicrXILRmFHW2MvaSU4UUNtEZDWVhfaqA61Z0L4KiQ9odJQdG013fWp7Rpzh/U0oQoMFAAp9Rn9D9ms9DK4eQVPzqYY4Ym2Cv2zjofYRiGuKv6pppyWNmT9TVpnziIgQJxprP+h/PLVi7d6/Y0HR8fmZVUEs+Bar8D5IN4KcB2V5A8Xbl0DJmRViTZYorZBrgbkB1/Mr46z7SNYaN9TUQHJ5wkH6qpAh5rYHwsdpNbhS9H3JK+DQfzyJ9TsBTdnbFMedF1AweLkL46xrmt+4vWc75QwqB6YSv1zMwO6wB9sMPABXTYjTSr3oyxte+SEDhHzxmS+E1R1PZY4/shRzB2QO3AIER3CwgH6B1GhuI201oChlHSPRkw5bjXwW+zo96giVr75rdYskOD51yW09zfhlsJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 22:10:20 +0300 Egor Shalashnov <shalasheg@gmail.com> wrote:

> 
> 
> On 07/12/2026 07:15, Andrew Morton wrote:
> > Could you please try that with your discard test and tell us how it
> > compares with the Locks64+WQ64 numbers?
> I tested your suggestion with the same discard workload.
> Here are the results:
> 
> Volume (TB)    Locks64+WQ64    wait_var    Speedup
>           1          0.116       0.104      1.11x
>           2          0.207       0.212      0.98x
>           4          0.390       0.386      1.01x
>           8          0.668       0.682      0.98x
>          16          1.312       1.340      0.98x
>          32          2.354       2.456      0.96x
>          64          4.946       4.762      1.04x
>         128          9.532       9.405      1.01x
>         256         19.501      19.822      0.98x
> 
> My concern is sharing the table with other subsystems.

I can see that - wait_var_event() isn't future-safe.  But otoh you're
the first to ever have problems in here (to my knowledge) and making
it much more scalable than it used to be will continue to keep those
problem reports away.

otoh2, Sashiko makes good points.

If we stick with the private array it looks like we should avoid the
static initialization and add a percpu_ref_initialize() call into
start_kernel(), which is fine.  Pretty early - prior to cgroup_init(). 
Just to make lockdep more useful for this code.

And that wake_up_all() in there always takes the lock, so 

	if (wq_has_sleeper(wq))
		wake_up_all(wq); 

should be usable here.

> In this particular test, the two implementations perform
> similarly. However, the test does not measure the effect of
> concurrent activity from other users of the shared table.
> I would therefore still prefer keeping the waitqueue table
> dedicated to percpu_ref, to avoid potential contention with
> other subsystems in either direction.

ho hum, I guess so.  I expect the patch will be pretty simple-looking.


