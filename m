Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C61D9606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRO5SuVC
Received: by kanga.kvack.org (Postfix)
	id A454D6B0605; Wed,  2 Dec 2026 04:10:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F5F16B0606; Wed,  2 Dec 2026 04:10:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BD7B6B0609; Wed,  2 Dec 2026 04:10:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1F43E6B0605
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:10:19 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3C51F40228
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:10:18 +0000 (UTC)
X-FDA: 85498471716.13.F9C8EE0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 91E9420006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:10:16 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZRO5SuVC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202616;
	b=QyL0GI1FGck3ceFTNV+dcJi99ePlH2PPjMQwKJ3WbXEcGZfLuLc6rYv44L6BLqpihkb5wD
	srHhkZX1mFH625r3vUqUkG07BgoV88BpP+HCYqg3qunRAso6dmT1b/YOpHFN+amHzPDgL+
	Z05x3v/Zz77/WnNiVDKAeQ5scVcSdLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202616;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Bw10SYMKPt1gB8ppufeHIVOieKYi5CfZ+OdNqK2ig+I=;
	b=KAm8I/+kCwaYkSB5MlSJCwdmnPkbqXIGGEKKULmLkQ/2JsE/128AS1SNOOWP6B6czBeOe8
	ZO2m2OdwR197s8Day6KjgmRbu3mOUSkgDJxEMrADC9kveECcQRQgmEkL5FfuVvxNFFLI3T
	EDwpS8q4NIUOm1xq4L7Fz4eyvMh/uQQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZRO5SuVC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14EAC62608;
	Wed,  2 Dec 2026 09:10:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68DA71F000C1;
	Wed,  2 Dec 2026 09:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202615;
	bh=Bw10SYMKPt1gB8ppufeHIVOieKYi5CfZ+OdNqK2ig+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZRO5SuVCVWm+TeItxyu3o2rPeeMNRh3b1Ujy8MJpFnqO6lNbxinkPTKanntiZwhnr
	 GTzwIdGBHVTaFG0VSSIYMe1vdxon+6rnpCJqTpzdZa87uMV3GvSXOK5e05IvDrQwIP
	 C7xvBAnCy4k+DcZPZXlXfJ27dBlQczjM1P+CBgJ72uK1ZmcC3I6KaAQOgFVwpRj4QS
	 +UChoE30LmZfxg8nwXQWT2PTzd4CCU4M+iIpIEsk+e7QS1o4K27Wf6LfITTYIdwcHb
	 kc0WWX7P0V2JjI8bvk3Y7Rc5SfkXVSJfId0IeSeV6G/IOlPQbAbMuRlzmnpeodLhf9
	 3VAJ2cCvIeIXA==
Date: Wed, 2 Dec 2026 09:10:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: chuanhua han <hanchuanhua802@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Pedro Falcato <pfalcato@suse.de>, 
	Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
Message-ID: <aw_fpcuaRgHvMhpW@gremlin>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com>
 <aw7IZ8i6pz9yHEYH@gremlin>
 <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
 <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
X-Stat-Signature: r6mmr5g9z58fidk4hn1t8ud7k4qdpj4z
X-Rspam-User:
X-Rspamd-Queue-Id: 91E9420006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796202616-952416
X-HE-Meta: U2FsdGVkX19xXJdOcivXm+wzj7lfKUSP2KfuBf7jDIpvfImVfVXDdzUwpOa2xNDUuWRGg1UUhukEtdvRN9YkEHRpaBHnd4/F1Y9gAgvBRiMq0Bll3kLwNggCnMAVC5z3C0NJoreeCXOOOWEn8vJKK9v6D5zVpoNO3p8w0vrsdXU2F59mkby+EDVvIPBq/rity+K1zT9q9DvvyLYU/ZomD3di2lHx/+0JqaZInBIqP81DFQUfOmcNQTJyRqN9LuvlBHvSUBUwOmd+LQHm4aGvIzgp2QnLY+yS7LHoJGVud9ir+Xz6XUlaByTmixLusLGZ2fgaLhF1CNoWXpP4lpMQ7RGoMcNzlvcJAwjmHZH4oli9aUCsvtFvRzO8GHVhXQpiRpe0X9OYNzRAlirffNvq0WlK3S9R39MDGnm/W4iach2Ab3bt0JiHs+119i/sP7Igr4SGvkoPLK+xo4UM+zwNs/Y5xYwsu5g11EH1fTHnD4xhnAYcbFPGxk9FIfsJO7LM8LmI73j2M//EDD3xxXTUgn98/yZjMvdNbb5mAb3Pt+UI8Y0u/ofMx01qTAxIUcTV5auWeb8ZzjehwVX6Xea6aaCu72+R4vYw6CNIhKW3JfNFgWUVyeSkLzZI+GP3HCumCYBGGz9ANaizvAv0SolWpaLKD8tIlt8sjHALeN09I5QZqMartLoIpf5OOYyu6vVzqIFWbGl2kEn8TWTGQ2ssqZ+HXSOrjlAkYX0HGlFm/OZpjM6LR/OIg8nuG4H7UFQnqhe/xwPmD22fTkMFq3ChU5+YWSENCpU7vpq1scLxAhCwoy75aJ7AevMwFt8aWnIlDWAXhfeR95gU27Yr+hYddCV+ZqHyIjiYxwVIM++U2k9oIzm7u9IM30ayK2V3LcZt2KpGtShZbqVdgfjEnMbP8rbxF7+GS+gsUo24O5tofgxxQXYsTiQNklTQhxIuAwFbyjP1clTYT02Jt7wGdyn
 /utTE8VB
 Z0YijUdW5Wr/zJDctozdOEJlu3ib1cjGqanvI85GSihRWfTmm4y0QCfFQKJbWjNkJFzBKiEsdC6dF9L/uE6uMwdmP2jnG9ZyJSGcz5HTRWaLMlpmcGif6vNtr6sDze8aHzS3UuJO8THalalzOvPtZP529qfWYVQKuXAcXci56lPmtg5GM4KkaAjP7JW055PJOIGfMAAkmWudaDvv+0tFHIZouT0iSDF8NVFbSCOKxs8vGxihAYx7Y+8MBn3g+W1pc7rmBIIKxhuYDEKVUmNMF/z+PcA3ZWxX5zWQgwPppeujNl+NgzKBm8acpVrryl2CvRmiLqEQIpfbz3nD+sQnSipiB+1ucCrrgsyVBGkdxD8pXAHCu6o9VnMYbJYDHpJYhkHgVAN9DFem8DoBxPCsOWV6+j73GJbh/uFzAD2sIu0HjforyR1H1jAys59miKFiyFwJGTWz0rkILYRyzrnFMU944K4jP/5sfmD2H9AA+F4v26O8JnSGTe+kLns2aC1M04A+/Bf6kvvIqQ3Qpk76XCjQhB3PIiHkZ/s6w9ef0u1yLVvquCjIgchBz44LgU6iCROZn7Q4i6q5M4M2CDUuddo2lhXJCLArucAua
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:49:55PM -0800, Suren Baghdasaryan wrote:
> On Tue, Dec 1, 2026 at 5:24 PM chuanhua han <hanchuanhua802@gmail.com> wrote:
> > I did use an AI assistant for this series and should have said so, sorry. I'll start with smaller MGLRU patches.

Thank you, I appreciate your candour!

> >
> > The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> > phones, so I'd still like to fix that at some point. If the MGLRU
> > maintainers have a preferred direction, I'm happy to hear it.
>
> I looked ahead at what you are doing later in the patchset and yeah,
> that's definitely not something I'm comfortable with. Lockless VMA
> walks are quite complex, just look at the lock_next_vma()
> implementation. Speaking of which, from a quick look at your
> walk_trylock_next_vma(), I think it might have been much easier to add
> an option for lock_next_vma() to not fall back to mmap_lock, which I
> think would have been enough to fit your usecase. I didn't spend much
> time exploring that direction but it might be a much simpler change.

Yeah I agree making a version of lock_next_vma() that doesn't fallback makes
sense, but I think best way is to model it on the BPF user, i.e. replace the
open-coded work there with a variant that permits it.

Then obviously others who have a use for it can do so.

Maybe try_lock_next_vma(), since lock_next_vma() is trying to guarantee a lock
either way?

>
> Also a side-note about drop_mm part in this patch. In [1] Lorenzo
> recently changed vma_start_read() to use mmdrop_async(), so that
> "mmdrop() is a heavy operation" thing does not apply anymore.

Yup :)

>
> [1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-1-257f99f551de@kernel.org/

--
Cheers, Lorenzo

