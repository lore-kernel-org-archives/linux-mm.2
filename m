Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94F19606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KdYugQBQ
Received: by kanga.kvack.org (Postfix)
	id A774D6B05B1; Sun, 29 Nov 2026 21:12:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A27786B05B2; Sun, 29 Nov 2026 21:12:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 940DA6B05B3; Sun, 29 Nov 2026 21:12:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 736776B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:12:49 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 04FB7120957
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:12:48 +0000 (UTC)
X-FDA: 85490162058.01.9A1AB61
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4CDF220002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:12:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=KdYugQBQ;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796004767;
	b=wULZVsaTVXc6Ha6eF85JI/Oe3WQoKLqi4gHZ0VNUJFwSG7ORVzvFabgB46IUkOQhtAOfQs
	FaHS70nwUV41iiSt0VhPsG5TExAm7B88tSvcSgM2DhXFbcwEbO0/jjqpQnlfwwzCDaIcnS
	uuHqo8eejWGy1mcvi8pUOigeZqoeVOQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796004767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uZEgUBZo5SDQA/yVwv6sSt5IrbhQXbrpEe7uFwuXrZM=;
	b=JTQ/OWQPmTt21ghEWSaHS23X/ZktQnkwC6UKxAI3i4R95/gfKgvTQ1JZ3iTmlVJGFRNVSJ
	iiqPHRX99JMcAjEngxy3jIuo7DCVCJZ4m4PjYoyCD2+uiWeAblw0SQIYbyGUNhpe9KPV/b
	CyXqVCfdO3jjQGkECmZnM3F6MDqIlUs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=KdYugQBQ;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B474D6143A;
	Mon, 30 Nov 2026 02:12:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBD31F00899;
	Mon, 30 Nov 2026 02:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796004765;
	bh=uZEgUBZo5SDQA/yVwv6sSt5IrbhQXbrpEe7uFwuXrZM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KdYugQBQrNF8kQeofI7ZVWtQenEMAMNsaDxsjonEDpO2en3o1d2CVuP7v2nnb4i1Y
	 sjTVsiy6n/u+yR9izeEZJUwaAckJjwX7wXv5SjdrJFHVWlinHk7y/+84APKWHL8j+H
	 vxOCMscw6FrAafV/zoJXAUuY8R0fOFifmHkD7TjA=
Date: Sun, 29 Nov 2026 18:12:45 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Gregory Price
 <gourry@gourry.net>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: escape the space in the mpol mount option
Message-Id: <20261129181245.b72c78f8e75252dbe582dbbe@linux-foundation.org>
In-Reply-To: <20261130020905.79031-1-evanfengff@gmail.com>
References: <20261128233747.60722-1-evanfengff@gmail.com>
	<20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
	<20261130020905.79031-1-evanfengff@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4CDF220002
X-Stat-Signature: 15bxj17zjwwuoxxkn6fp4c9z5syh6nft
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796004767-307932
X-HE-Meta: U2FsdGVkX19wnyC3a9Y3LF5rh8MU+CfY87YP6ZdcLjpGkC9HfPnEkYeuwlZn8S/T/LnSAKrHdbwASkRwl4zgVbwJFqQK/e6j9m4HqoEbCH0hQ4wKe81DCaYNaocTsItGsLrzk78/fufB5YQh4J9SnJwA1XZVRIEfWJ+O2+RFha+nypZpmohkhpBnFXukDibKATAq/3PHaEWFEpLZdCe+A/bNWfPs24uCF7JjG6cblug4kZ1CfZp2MJ90h0L46I1MG26sCNfe55tYHbSd7/r6ABvh0KXGf3SuFaKXEqeVeFsopiBPD7eGQuITQ+mlRhxCXoy8nQ5oE0QeTkOynpZX7iOqO5R8+m1/Nkkm+px6SPhgyenam3N4X1RKDSdSy50NmU2/W9fvuaDI1Cgj3gt9a3LY/XmPCep5dt4oV3zrmbawXgoDc0Scsd9Qu3CiCyP2d3ExzKZgDq156r6E2V6m++HVpJL/3mzwLITtH6fqPTyg8OGzIxJQCKViIiMf0YQcVMzU/wD5Z5+f/wAWZkCQhHho7NNgt1hOkbi0GkDdslQ4vaRnFUDTbtNZiOCyU/czAwM1u9/mBGkbVO0Xat9sCABBJR+Bw67lsE1b98wLHNyn/0kToTmEAJOGXAPa3s+aswWWOCNyliz4c13eqisGe2vZGRczzjbHJz9AVS+A8NOdJTNvrJffOzdlJrAqiwwMcVJ/E9w+UZMlsrosxgRVHogEvdkhnHA6A3oU8K/xKoj/hkFQP8TF/ERB2LufdBflPOKnrFKog5IPSDGErynP+cj8zB1ga/sZX2uQSwKg0QmqsWlvuFAul7t3iUjBusoXYGHItJtr7U+5u+JTs52mA4H5sen4ltNeomf6wLYbnwjxj8JDHMqDe0bhBJrEPPhTWp8VTggpgdgJIZQ9IFqkCJm4vZpE9O/cCKZwNlDxH5kODK5K737q6z/ptBWBO5pPveOMLnLlcCQAKCTi9Nu
 h294EF8D
 i0V869eMApf6VGUM70idkMFxvmp71Lh+6NkEXYyT/bmh4dI1FeU49GqwAfhoXEF/93OVUF9N4DdAsYQb8Y6zX/ycIBZXE3CE4yjuHpPiaoyrP1A/jpdGFvy32bLWOmpkvvxFRzoLXbhyYC+CcLsAYD7oDxQzBUHw4XDmfbO49G2Mxm9wlmojx8S0UUUq95B6K59Jc1IRX17vG2AVtfxQijVZQCke3CeLLK53wXsQykIuji/pY6Nl4/mtSpuAtYbLshndFKbwQ85R1Kox4fZEmNGicmYLHca+z4R9HWthfZX3C7DhVeyLBu5QzfTFzOMvQsA26jc1CHE8fRjHV+g+y37UwGPfXT3wT4b10fA1eELX6SMsghH876kQQAJPncNfj46ivMN5nNL5h2kkLxD9A1hyoULjxRCda09AiN5WDWUImuhof/2QJ0BzJ8IQ43j5xPsOv4cI3GXweGdTIzhYuXkLtnobisQ/E0JI2Z5pbUToqCV4H1gD9iYaGVb/CLFIz6yuY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 18:09:05 -0800 Yifan Feng <evanfengff@gmail.com> wrote:

> On Sat, 28 Nov 2026 18:13:19 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> > >   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
> >
> > what's in /proc mounts at this point?
> 
>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
> 
> That is seven fields where six are expected. findmnt and getmntent()
> stop at the space, so the options they return end in "mpol=prefer".
> 
> > and what does /proc/mounts look like after making this change?
> 
> After the mount:
> 
>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0
> 
> After the remount with size=128M:
> 
>   none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=prefer\040(many):0-1 0 0
> 
> findmnt and getmntent() decode the \040, and the options they return
> end in "mpol=prefer (many):0-1".

Great, thanks.

> I can send a v2 with these lines in the changelog if you prefer.

If you could please.  I expect David will be processing this patch.

