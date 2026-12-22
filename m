Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2187606A33F
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 09:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlIvTbfO
Received: by kanga.kvack.org (Postfix)
	id F104E6B05B0; Tue, 22 Dec 2026 04:33:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC0EF6B05B1; Tue, 22 Dec 2026 04:33:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD8B96B05B2; Tue, 22 Dec 2026 04:33:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C05166B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:33:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 32E5E8024F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:33:07 +0000 (UTC)
X-FDA: 85571105214.06.748BC07
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8BFDEA0010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:33:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BlIvTbfO;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797931985;
	b=phyQ91/yfKWtPjkxLbequre9tKiOuUT6Hca2xRLl7hFFEYhH67tl8bS/HbsHe4aLl1kely
	IqzhczlDofu4EE5t1mpXu5yupnJSS5E0vGoZ030sqDnwm5MqQQXWfpHgwt0yCbMWm4cQM/
	geJuB/f42n16xD32XYnrN7T7x2D3Yn8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797931985;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CtApnFRpimgUVIHJFpDcpB9I41x74aRYanGzV5F27jQ=;
	b=ZnZi+Te/mHGTGscYheZEfi5252tBhB8Dg74kEYAPQhyL7TGv+qEZXwRrfnheRZngHQ91i8
	zlEofJvI+NP7BkgnhcHJX3LzuAbA7LcvUqzxxaXdN5z0P7+1xOUJ/jZmUv+FAvF0bTwzkF
	71JatgIZzP3oA74tVRn4yoA6d/EZTts=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BlIvTbfO;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D39F861389;
	Tue, 22 Dec 2026 09:33:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90DC1F000D9;
	Tue, 22 Dec 2026 09:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931984;
	bh=CtApnFRpimgUVIHJFpDcpB9I41x74aRYanGzV5F27jQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BlIvTbfOOn9Z+HrqabAAvRaNoe4wvLaMbdyY0ecRU9fnRtQP/vpmvrdw+YfpU2eNt
	 ZvBz96eGGOJWn+ERGGWj92FOEATNf/qFkge4X0oNjvQyNRThxPdYvGdGMVLesc4WkG
	 wH8ZaWHI8tPRhWGYfjL/ET1fG/xF1cSKPU8ePLLwO6eGBCK1iyx0ahiN7aoSQZgvKR
	 xTbtW1+DLFw8jI8J98UcDTF30kcvRMmXiKetLi8/u1tHn09W8y8NOiBHa9vt7r1p8x
	 fJJEoEfAO+zRqrdR9RBNh3r1TeKc63bUH9o9+FbTa+cyy7kHPPQZs7lo+q2p7h/QBf
	 kFrtIg70ZcP9w==
Date: Tue, 22 Dec 2026 10:32:59 +0100
From: Christian Brauner <brauner@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Harry Yoo <harry@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Linus Torvalds <torvalds@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: memcg: kmem pages freed with put_page() don't use the per-cpu
 stock?
Message-ID: <20261222-entsolidarisierung-unmut-rache-92c665034b30@brauner>
References: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
 <ayaC06NldhdRF9uh@kernel.org>
 <ayf-YkpDE6ri1vdV@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayf-YkpDE6ri1vdV@chrisdown.name>
X-Stat-Signature: xi7apquyzrruyngg6pjwd5o858nz61ak
X-Rspam-User:
X-Rspamd-Queue-Id: 8BFDEA0010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797931985-179810
X-HE-Meta: U2FsdGVkX1/K/poIdaMKsZa2Inxe5e6c2thn26NtWWMU32yrxbVzwkzlrRJYsZNkX/2bmJCgW9FC1Hrkrg31vvSYNg6sEYm8xvyftyUDDt2Z6Bh41bmbo9VN/Yuhloa0bUPMHdbmDvAUIKqKGixPVMvjXguefjHegoNvEXnoR0cE4SYsZspxx7Ekp+1duO9rC3nFLmBw2E1tvSckJRe8tVT7PsV+Hrf6JIzGtLVVyc/nxve/uX6jfPODfDzScFXdMwzQBqAX7r80Dqybk2QpMeuoZK6t3JRKUJgRI1zR2041dqdG0V6VcrtYytcypXyoW2ivuaqHgcJ8IilD8L14e6Pu+tlj9Qnv0IcT3AMCorQtewvj5YXOQXYE3Np06wdhsO/1qtuQFjHRVDRl0j0TUfr6kHnBm58b8k37cyVBqgNUwjeqvraz7WNLGEBsYvgvvEsUrfRUWzFwPn8STeBOezulu2L11Z1kP3Y1xX8HHai8FpeF9BPaIfmrMPJ5ilRhNsTWMHXI8DNdqOYDKubPzcIqOmWfvrUpG1Bwx3u/3+ew6sCDPcBqTz4HmCDZawkjicIT/9GspZI22C/lptHCvxAa7crGKAgSo3iHcXdxxrAbm0fat+7fGm3jjSMY1LFcf+8gWyaTloYvUF12ApRvPUW8gpxYavr/bsZIUbmPQWxJv2ZEOd7zCW7dH4uoi8dF8ZbYNODNuEbL1a7SZ7UZJWiEFG9Fv0Z4gz/78L0zmvuNWSA0fyQMZss6x2QzADgUMhrgk1WmCBQ6OJLsisJ9s5LZKbApMQFpY9XR4tXpUxxkdCYXc+Xr2aUfYFXuNVPgVbwCgu9nadU3wsqirYWf2vLJyQ3aH32Ca015fcapmBeoQayBi93US4q0kSMQ1SL9h6hqioLfvbT1YIIThss2XT/N/quBnQSQAHbvFpYa3kR0jpduOL2Mgb09dkvwI+BmjYeZATxjeq9TzjSiIY/
 113MFbNI
 YrLHDoTevMufSIt4Q0XHOg6cU1yRYaLIhI4LV0ykwfKJuj43G94LTd1/ARD5wOozJVPWVnHeD6erAb1ARxwZJXKyFdFeGRd1YuYU7WHeEY6a/UGpglTHNbPEtaUbC0DZip5mTDCZC40U2zVzFxP+kZZZ86vc3r15HXyXaeg5izr7ZThkNfNo2gpfxwtVkbdkhkEN05zQWZAZuWNWCCSR3dC11i/pLXBjoNL20l3uPBDNl7z58VANGwnkdC9qRUJkWwNbQ/gg04rtlmUzIuvZvd5DZIc01z4wLpda0m17rgtZ72aI5s8RNR+xIdK9mAJQYo7Zy8uYZ89nViBfNhYhPNeplFcjvKslVrye0UMUD8WAaDyvbZiH/jisL9lkE+1z9UsPqGdc21Vha9i85gZgNMlGF680c9r9VUQmc9UXfA8Zai35vsRyeKTvoIDBJW8oNqsAseYe7O5tpZYKMsUHxVvh1Z6ZeSuGHij4qOUEzCS6qNEl+LrwGuKWu3+J/9WZ/0BhBX9Z4KyH95KJ4cd5uVtcNr533GlzXVYtxDnzQGtuA6T4aBI03FUSAOp12tZEe0E9v/IqQArsmsrK6mnqKCmO487CqrLpyFQyH24BFjEIIW4+7+RCu9cxOYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I ran your pipe pair program (now that's a tongue twister) with one pair in
> a cgroup three levels down and counted calls to page_counter_uncharge() per
> million write()s:
> 
>                                     mainline  with my series
>     writer and reader unpinned        320209            3648
>     writer and reader on one CPU      883026               6

Oh that looks very nice. Thanks for working on this.

