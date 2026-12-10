Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CA4C606A684
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=o3+dh1gf
Received: by kanga.kvack.org (Postfix)
	id 7C9056B07EE; Thu, 10 Dec 2026 13:45:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77A4E6B0813; Thu, 10 Dec 2026 13:45:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B81E6B0818; Thu, 10 Dec 2026 13:45:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 423496B07EE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:45:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 481241606C7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:45:21 +0000 (UTC)
X-FDA: 85528951242.27.7A9288F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 773C82000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:45:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=o3+dh1gf;
	spf=pass (imf31.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796928319;
	b=KGteXFoc17orAnncLGKhMVYjVhqUYJv8jM2nSZ3OVfKZMYbc894fa3jM5B9rlhWt4zDyvW
	UX1rZ6Wc9Oeax7RGhFtHGIvYBak+nOzKp26+E4ewMMJfGBkb/TuLjSetsLWfssJ7bqA3dX
	1mx33nv4GVdMGX9Kl8I1/mXUkmO4q3o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796928319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rOo2rxHEMfamds8INqIeyVuOZeUZGNZqYMbwuAPOBTA=;
	b=l1SNEBdT45rsHvob3lA76oTlHwe2X8We9sV/ymgByqTOEj8Jj1NWHTrBDUjaKau1dJ/hJo
	XF0TIjsFk3Hk973PlunnrHLRfGrbFoZtL0z02Pz6Slbc0GGuR78yHCAP/o9aJFSw9AW0+Y
	2OQgys4g6eP6MLAV/3g9K14ZQ+79URs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=o3+dh1gf;
	spf=pass (imf31.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 24FD761CF8;
	Thu, 10 Dec 2026 18:45:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC861F0092B;
	Thu, 10 Dec 2026 18:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796928317;
	bh=rOo2rxHEMfamds8INqIeyVuOZeUZGNZqYMbwuAPOBTA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=o3+dh1gfISAlqzJAWI9gt+BTFwnO00hrzG1bRSmjtBDaoWkir5ZsYFCQNNlpi1nMy
	 5UBeuFt4+eZ0S2QdcTqTQUg5hJS+D/E1P3+A5jiShTWaWNOY4asgiUCSqwL1UsHw8N
	 VXg4DNtAPfXUDWh8HUjvs7afacGlF2VIIW/B7VuM=
Date: Thu, 10 Dec 2026 10:45:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, ljs@kernel.org, linux-mm@kvack.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, jannh@google.com, pfalcato@suse.de,
 shakeel.butt@linux.dev, oleg@redhat.com, kees@kernel.org,
 peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org,
 tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-Id: <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
In-Reply-To: <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
References: <20261209214808.21440-1-mason@kernel.org>
	<5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: to1k7zawyk6sqcdbe7smi4ezroep61t5
X-Rspam-User:
X-Rspamd-Queue-Id: 773C82000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796928319-805946
X-HE-Meta: U2FsdGVkX18XWAOwiHOZeCTo6t11XztwT/BEqxONIPRB7sL8FrFuH7kji/9GH5PSJycjmKS6Du9KE3UQye/+NOHo6IOhalm8WZsX4EHbpxOcUGBgiDZfdvoxMy8go3itD1bdV2aO8dKJhTrUF2mygHkbnB85irwAJQpW31ujEm1QSQgcIhRqmyAHPYy5IepdDdOqtPIcRGzLdJURdQBivCeWeIsIpJQLLZ1mG1lIvXnFSCJ30zVFcY4N2TLKz6CO0lvqqm26kNbnOlpqtUAeKE508WdtzxrSaod19JEdDiLBl5Qz6vkvm2iToVVgqRdOl+C/G6RMPZIhBWZlAu8Wj9ZpH0T9I69GQpGoW64EuMAyEZorh7fecnvU9oqL4Pq6vmrz+ebLGYvhNSZZ+LIEawSR8IRaI3pwhSmx1dE98eET1Dwy6y6i+G4mdIT6bp5Kicw3hQihsapWwJ2bO1XAyunAwxRNXRjWUUtfbBHJh3nerQNZCFNrC/Ez+V+2EBeNgfUXyrxhDcxgAjBGF6IRXhqATZXJZfgMFkLIlMZ8pQdRL5ieJI0lp4lo8B5oektpWV5c/FycU0mMQtKl8PaPTSAa+YpiiwBVeJ80rcRd+X/1OOaiWcT3eDeLMx3xu368ZDQ1psHhc8XHYnCAfmM/vSygBaKw8KAcMte+skpQ/8RdBLEd4EMw5pi+UNjHWew88BLfRrqTDMjbjxlHR3QJ2ta9ndCmurtukxVDPl647AZxpx3h0YQSEjEwaxCo0EzfBJwe7Amle9y35MYVNx0DL6ETT5kSqKNoA36h0cUA4q2qUl47D4ly6Xpwvp5DAje8RZamZsw7TpTF8TgWu+iOYgD6Nl2M43lmLmrvODwMjiT+RkDDzua1j4Z/HFaFVhb3jAUJjYs4WWDmPw4FlF+Xih0edknSinrbNWbm0BiiOF+eFnIazHokzH5R9y07OHa6eUk2D8o/+PJLRZlp7Rx
 n4Am+Z1c
 jZwEe2iZ9CX//KgKnxYAfZ7rXYfFXPqA8uiHvqHhHNQV53sKoMU1gG1vEoUJLPfuMsuxh2ztAecFb7jzIs93pRtN0V7dxHVjWPiLXVfmB72aupd1JQqk0ir+GXex0+aP0gi0EPbcNaR5KlRFmT1YjkYxyJB/RM0P0tm0qvZerj0nW8zZkxYHzw0djaFtXw2KBzGf8syMR35rfj+VNUzhsyuP4MglCMo2TVHLQRyNvZ4p/ovpBkgYjMm0f48ura1ty0jJuPyrjqwrSaEs6b1c/n07qn9JaAvs4CTQg5LxmVFM5iW9j6C65tQdhZ5uKAJ3xTrEzDqV3QibhYU9zFVV+MbwbkhbVYDAvswJCNJ5lOX/VGcj5kIo7m+/B5pvIRWLicJaoWpW33GxT1jYuDbbJOnKK/txtAmihkQnkLOg1luLrNiNGLISc1ZpVCBKdL5NXs63rvsjENffcVgplvE89SPxzz6XFYqHcN8LGS1w4yKTO/IikUppqrjRW7Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 12:54:13 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> On 12/9/26 23:00, Chris Mason wrote:
> > Once an mm_struct has more than 2^32 references, mmdrop() frees it
> > while it's still in use.
> > 
> > mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> > Files like /proc/<pid>/mem hold a reference to the mm while open:
> > 
> >     open 2^32 such files
> >       proc_mem_open()
> >         mmgrab()               /* mm_count wraps back to 1 */
> >     close one of them
> >       mem_release()
> >         mmdrop()               /* mm_count drops to 0 */
> >           __mmdrop()           /* frees the mm while it's in use */
> > 
> > The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> Yeah, requires a bit of work and quite some memory but this should be possible.

mm_count is ____cacheline_aligned_in_smp so this won't grow mm_struct.

> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> We should definitely CC stable.

How come?

It seems pretty theoretical and if someone is permitted to open that
many files then they can blow up 32-bit counters in vfs (dget(),
mnt_get()).

Unfortunately systemd went and set /proc/sys/fs/file-max to LLONG_MAX
so there's no protection there.

> commit 44926897b6c21a5fc2ab034bf0b72d358309655c
> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Date:   Tue Nov 24 12:26:19 2026 +0000
> 
>     mm/vma: drop mm asynchronously in vma_start_read()
> 
> 
> Which makes this easier to go through Andrew trees. Or I Andrew defers Lorenzo's
> patch to the second week in the merge window.
> 
> @Andrew, just let me know.

I grabbed it - easy merge.

