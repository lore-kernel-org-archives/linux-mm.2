Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 164C8606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk8jS5jk
Received: by kanga.kvack.org (Postfix)
	id 3F5AF6B05B8; Mon, 30 Nov 2026 09:12:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CBD66B05B9; Mon, 30 Nov 2026 09:12:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30A006B05BA; Mon, 30 Nov 2026 09:12:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0E6946B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:12:02 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A1F28A0AA2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:12:01 +0000 (UTC)
X-FDA: 85491974442.22.CE147AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id E23EB180017
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:11:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wk8jS5jk;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796047920;
	b=XXYErCF0nukllibVrq/d/pZQkrs5gZhwoXTxgaD+RBOIu4TAojbWRVxKYOeoRT31C4N8o9
	d/xJNKXsHLHKNEIJVOjLrLP1SRSq0JTKXA0O/nA/l23TlOkwJ1vLMD1tfcyQMVN03hXylD
	CXqqhwfWx2VM77AKiIezb6lXIwXx97Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796047920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gd/oqILBjQTuElbBpaDTu11XwSihCXWgqdZ39P7ZvVY=;
	b=GR+zktUdOb7K3UjzhnD77RoWt2UCRlR4Q6N0Z4MJGdtYa5Y5rtYfzclip1QP8fEUKE2rgG
	Ybz6qoIbHWgaJqVRb9/mRDz74LaPEz85mS5LKqJg3Og4MHFMkclB/vEjELV9tQt0XyfGgh
	Hzccvv/Fus9gdNPbt73kK6+gmWflJWM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wk8jS5jk;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2193E407E8;
	Mon, 30 Nov 2026 14:11:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2991F00925;
	Mon, 30 Nov 2026 14:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047918;
	bh=gd/oqILBjQTuElbBpaDTu11XwSihCXWgqdZ39P7ZvVY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wk8jS5jk6VeuUyi67pinIASSRkzMKHCfgz75dgmuD9ZvPXEXXc6lKoUEirmsyRb/Y
	 18GtSP23AlXYJTniwEcqO4eKv/wXHH5DwC14cROx4hgp1huYTcjP4W6RJxsZhSE9qL
	 3l7n2bKKbPbwlXBo0zK6oIgibk9YuuqaFsNB/lhgCBq7V+aBr4bE3iW7M8810r1B5U
	 sQYzAVXWSYqub9FgG54IQXqHbMOwKfFbmfrfndxb/4/t8Y5wYLB4JBCyqoj0bX0sNf
	 41uhBykKjoeCUY4yNQE5rFT6h2suaM8NKydH+srgJ1FkIK/q9u8Hv7uUZ0F9NAXNzQ
	 Q7FvDqe8ZXn8g==
Date: Mon, 30 Nov 2026 14:11:48 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Pedro Falcato <pfalcato@suse.de>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Andrew Morton <akpm@linux-foundation.org>, David Rheinsberg <david@readahead.eu>, 
	Hugh Dickins <hughd@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Rientjes <rientjes@google.com>, 
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	codalist@coda.cs.cmu.edu, linux-mm@kvack.org, Andrei Vagin <avagin@gmail.com>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <aw2EBtiCDYL1G5d1@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <awn9Qfo5LfDb5aN7@pedro-suse.tail5790ac.ts.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awn9Qfo5LfDb5aN7@pedro-suse.tail5790ac.ts.net>
X-Rspam-User:
X-Rspamd-Queue-Id: E23EB180017
X-Stat-Signature: 35ufbco8rdkyc3bo8apcd5ztyta4q7ke
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796047919-747268
X-HE-Meta: U2FsdGVkX18di0trnxxdyZOW34SJQThaNp1CqQhV7jFZF1Zc+IhAMH8Bup1pYmfEr6ssHc+eqlrlsxioIhWzEs/fQGryPgMCKWG2Ab5xeee3GnSDOCQ6uFLDA6IVBKa/4upnAQVFSJBfqLCTBeyWoC28HJ0VfmOIAPd1vLfad+Ub8w5egju4Q5nvpnXvY4c0Oc91vL2Y3EctSnn5+DLBJ/JmMU7JoBSdtMBxzJCE3bdfTSZYt4acwi3vJ8Fpsg85m7cz0Xn1Pnh0p5Lz0zrardXFvbv5ReVhuWD4IS9007HeYk66C5i5Afl17X1sWbafm8saQ90j/ueTzMHEIVDUfK14mQ6NQ1B1K8x2NaAv2WMZ3Uzcovl7q+V9YGhppXN2axARdhRqOD55rcESm4kHIZ5L7dillPJAxWm9p5fZQuQHb07Sxsq5yJE0KeuxbZbD9VCT5TroPowMyVNExIVfRtw5CmsVvJnUANT6OEB6JJidMJvIAWl6OyKThqk7VvzfYK1d7Brk/zVOo3Qec7sTesRyB8+fJ1VFm7JeH8LcKh1fnjUAZcqdjL1enYyDEJQBbeIIpsKDSKohiR0Kthc0m9Td7W3i1DqwLvAuKb8CtR0Pk93a9JODuT/UfL49N5O+QsvSvY7s5BLSRzKgTLb9DaeL1bkY2u1oFG2M38z0Ss2hPbJgHX0XKljnUlQIZasbFgzYEWugYLbsnWlnOpsjQ/RXrU0vc2HEFbkdM7jeV8Wo80ousXSfOwyDgoYFZEWhoz9geMnRGlF3AV50F87CICg7d5kpS/RbRV+qooth+loa0cwVTN8U8H35LLPac8OulYHZm8JxGPIioAvDK/1esOkvJVloQW1RPmN6Tznu9WXA295wlZFvPs2edEr+4SUJkYQmcw0n8oDxJ4nIdpM14dScTo6KjOikz/t/zEBAmLryR0We4wLm6PkG3reRMpHZc+vXagG99dAJA2cnYe8
 /ID5oRSg
 ENoYp/8CrMUgY3X+N6RQVxQhtQzdL0kbeuyE/7Ynp9P4Wdbk9mn0cclknWBpYd5OprwY1YUPUakPKRYiCyn/7+h3ivPdqOxR0LizwrXEbgk7OQaS13UAHSAn/ZddOvU2SYwQ/dlm6qTSe1fK8yHneEKkjAoOa3VcQf/9vPY0z2RwnQ/6pzYsdw2eLJwWXhXmxmkoZIoCMWRXzXA/qYEWDgcS7YepjC2NzlCLPAmCw+NfizCjwYLth6QV7IZY0pAbPWkeq1f8rYcMCJG5NJznNw5FPnz0ThlFT5jZe6OTf7SfLb8PbDZM3GNpcbjVCPNt5PFRCZS+xPvRHAxuTNGnNOYedhuKNhoIL4steHnyqhe23JNH3NRmSMMZb3Va1SySf7g8toLOTfPstzfzduygBm5Z7pVOZRFsoGwSdW8twgRuGN3ceuSwsCqaR+xCG883oNoDhl3wAdeObBXdK2cREYb46p+Z7SYezanBTuhqAv/KanEpRxlqq8UuQGLBFxYLXNP+jAi14IBTkSF9p+wWkGFFrbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:01:32PM +0000, Pedro Falcato wrote:
> On Fri, Nov 27, 2026 at 07:45:40PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Coda file systems stack differently from other stacked file systems.
> >
> > On mmap(), coda_file_mmap() switches both the Coda inode's i_mapping and
> > the Coda file's f_mapping for the mapping of the container file. This
> > causes two problems.
> >
> > Firstly, the container file may not remain pinned, at which point this may
> > result in a dangling reference in coda_file->f_mapping, and so a
> > use-after-free in mmap() or lseek().
> >
> > This can happen when you open the same inode across two files, mmap()'ing
> > in one, which assigns the i_mapping, and open()'ing another, which assigns
> > that i_mapping to the file's f_mapping, if the cache manager gave the two
> > files different containers. Each file pins only its own container.
> >
> > Consider (A, B = separate open files of the same inode):
> >
> >     A, with container C1            B, with container C2
> >     ====================            ====================
> >     mmap()
> >       coda_file_mmap()
> >         i_mapping = C1's mapping
> >                                     open()
> >                                       do_dentry_open()
> >                                         f_mapping = i_mapping
> >                                         coda_open()
> >                                           cfi_container = C2
> >     munmap()
> >     close()
> >       coda_release()
> >         i_mapping = &i_data
> >         fput(C1), the last one
> >                                     mmap()
> >                                       mmap_region()
> >                                         mapping_map_writable(f_mapping)
> >
> > Secondly, mmap_region() takes a temporary i_mmap_writable count on
> > file->f_mapping ahead of the mmap hook, and drops it on file->f_mapping
> > afterwards. As the hook changes f_mapping in between, the count is dropped
> > on the container's mapping rather than on the mapping it was taken on:
> >
> >     i_mmap_writable of                          Coda  container
> >     mmap_region()
> >       mapping_map_writable(file->f_mapping)       1       0
> >       __mmap_region()
> >         coda_file_mmap()
> >           coda_file->f_mapping = host_file->f_mapping
> >           vma->vm_file = get_file(host_file)
> >         vma_link_file()
> >           mapping_allow_writable()                1       1
> >       mapping_unmap_writable(file->f_mapping)     1       0
> >     munmap()
> >       mapping_unmap_writable()                    1      -1
> >
> > The container's count is negative after munmap(), so the next shared
> > mapping of that Coda file, if it is open for writing, fails with -EPERM.
> >
> > Fix both issues by no longer updating coda_file->f_mapping in
> > coda_file_mmap(), and by having coda_open() always assign the canonical
> > mapping of the inode, as do_dentry_open() may have propagated an i_mapping
> > which coda_file_mmap() redirected.
>
> This might be the most confusing thing I've read this year?

I completely rewrote it, you should have seen what it originally said :)

Unfortunately it is _just_ confusing this.

>
> Anyway, in the sense that filesystems definitely shouldn't be poking f_mapping
> after open:
>
> Acked-by: Pedro Falcato <pfalcato@suse.de>

Thanks!

>
>
> --
> Pedro

--
Cheers, Lorenzo

