Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F589606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqa4jH5t
Received: by kanga.kvack.org (Postfix)
	id 62DE26B05EC; Tue,  1 Dec 2026 20:24:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 604E76B0619; Tue,  1 Dec 2026 20:24:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F43A6B061B; Tue,  1 Dec 2026 20:24:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B48216B05EC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:24:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C24E81C0881
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:24:27 +0000 (UTC)
X-FDA: 85497297774.11.35A556C
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	by imf09.hostedemail.com (Postfix) with ESMTP id C8A56140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:24:25 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pqa4jH5t;
	spf=pass (imf09.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.45 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796174665;
	b=NK3aIARAYnKCmmXpuRyNDSrYeMbcp4sQBQHjas++/95mpcrrKtwcEKJNHZi6DHxWHjB3kT
	Z+LGqJ5v1u5CGi6b49PxLyaJaSzC1Mu3eQK6RIiuW4PAjFXF6DUTZFKtqo6Ub0rVqjJ49E
	6Cxa+Av3XWGY5LeQXny09lPG9swsFVY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796174665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sQNLXqqwHd3L84xGyQO8JAICSB7PWCLw4HmTXBuGInY=;
	b=s9harGqCfEQqzS8ZERTjoXr0bEg18Qvcw3t08dpmuaJz3VkKnsKRICJ7mybLIHqhsE4fNs
	wFy9OM3h5Gdg75qt/Xl9ZJErblPlw5QZOGCjBNPbirY6zzpkjnrDyX1f6Wob4grqe2W7VA
	2WFzDBLQXDm1JLr2UU1OfiCfX9objRc=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pqa4jH5t;
	spf=pass (imf09.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.45 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so1165602e87.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 17:24:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796174664; cv=none;
        d=google.com; s=arc-20260327;
        b=IjwXflj79MSGWpVLanzDpSPLoXk4wwMpwtYVfVu5M2UZLFiC9Cw01wev0Yg9BDmz8v
         SYeRUzKQ8oLJCZym8w/ZC44nNYQqKq6JVLmEylczu4OW3b1T9/2PLkVOBw8weZ6KWYh6
         t+dglGlyOAlIXkLTdheB4iBXQuD1oBufLtSZ2fHfjrdNosDgKLWJz1DjVkTahVT8i5y5
         ZVlELakZc3+iXF9nEUXq2RC/tJ6gXw0FHUA9Ut+dCh4OBxZ1/wM6YRIgn7i2O+VgSuVC
         dnVe/342Kh+do55bJFQXYELZftaYT5Qz4aofe+BFvSwMDnTJ1xW6mpxf3n+sU6h7f5pl
         an4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sQNLXqqwHd3L84xGyQO8JAICSB7PWCLw4HmTXBuGInY=;
        fh=ls+AKC5pEjgfB49HPw+VrTRU3x1wQgBraRgbejSxXDw=;
        b=ObE8fzR9gyiK/7przYAbC1MbHkjwbhTvVcg/GEZau4mIkejIlkVaK1jtez2r5KDcJN
         5jpVuSCn30CLHWFkKWpw41LLRl/C0UQoNZCSbaUeomxpsj8V59b51OXPM2ZGVenFDBO9
         V3odZvDBKe7+5A30pEwRzRdT5ySNA1RpWqoMbdNXGYgcrUuKYECLZHZegAvf2hXUpTUV
         gHvbwkYDvDJTVUvGH7rdnW9wLd7V/NnfnkmCTlG1mmRK5CCVevSG2S22tOvYmEBEIR/u
         0ytLynocAeZNCpWGBOwCSQFQ5+oWAQ4JXamxJPiXIse0kXKvwLclQhC/yjHrgYJhiyN/
         RfgQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174664; x=1796779464; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQNLXqqwHd3L84xGyQO8JAICSB7PWCLw4HmTXBuGInY=;
        b=pqa4jH5tdeS5cRSiY1l3rk7t/IXtaP+5nPh56HnzlHxSqI+s83mZz27Rx7JgKNAqkg
         XxTNMrmS4wfVQSk2HlaNldgX/kYyBkW5v6cU2duUIfWzN+B5Cn92/IbpNy+JBnL9+Kk/
         gT8+y7AcUWTKMf8QvtRo14PVf7SMLN9w7a9vntPnztLlDnHiNWYu5kirFbmrmn6BjC0v
         9spBmscAKcxvNrwK0F7hHaOZiXMvqG7ecJbDfUktJJl4/VEeB6r4qDSemmAJsAvvUvgu
         z53+2rtiM1+612DlM4Zr2yqIG72vV5IuafICz7RegGO9QIGiP2j31zhPaj3y0DAvYupZ
         dA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174664; x=1796779464;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sQNLXqqwHd3L84xGyQO8JAICSB7PWCLw4HmTXBuGInY=;
        b=A+tRQNIzxN/HnbV+xORnGjOT8h0frEcSF3mHTe7uUBPjjS3cJkk+7UfPba3RXZp9wj
         uPXxLa2NtUPgy6Su4ZWz5sziwV8Wjk8rnSwRhAhokEiQGeiFav0n28zyyZHzISiZpFE2
         ibGARnsTB1Cd9R4UqHzzefqiZikApCRFdFaY+tPCYP82etBmc8ir1Pwh/QcWq/cgfhPY
         edsJLjrsNiJVISRuekuwZZ1Yw4UkYQcx4E4G5Cct2MDhdyzvmWp6IxwD5Dv8qqdSSu7D
         pKC3XgnZLjqZs3DA/keRPycfZ4/R+E9H+2KYu82fzWfhDdQuKlfiE6KeeK+A9nB490rc
         Q4qA==
X-Forwarded-Encrypted: i=1; AL+hErFwDGs+iktbxC5EQoEFr6dAqZUGAPevcTnUvtcpiQ/Qg+3wOkWdUH3yWanDbSsXGdMDT1E+HW7Czw==@kvack.org
X-Gm-Message-State: APuU4Z8OQroWNVGbe0LhIIXLYvetaA94Zifgv31s9U5kwMsQ6H8m8n1A
	PN7Meae6/WkhKLMWnKC2s485Un/NKT+V9E563sL03j7gICF51LImBDTRcmsLEeNomxYnzPWUiPj
	dXUJh2u3G6z5m5aFDCiw1W2pVJ3Acguk=
X-Gm-Gg: AZFdTZc+BboksiKnlouW7QQ9cLMLvjfK2A+IllHlw5dz8Z6hCv3dkQtFVkTM1fP3syN
	sEL0+T7KwrGL08XsFQx62OM5KnUPfWzfYJZNm9Xj7XMv0nUJNndmsMIOgFdXi+aqg+RVSTwfaRP
	itpkGQKSH3WRumoywj/waP6P5PpxkOKn0jkfHesPcRJyDTotjB8JqEZVBdwJzWZY/XiGnsps2KC
	IcUbal1DwhfaCR0vG3mbwHSGGrIM15It/JXNVshA4UZFMn4+EFutgKHofvgkY52sR/fVJph+/ru
	NBO6+FZHTMFjz12Wkgxet0GFOMmVk9Jq/BhOGdkPR3EadnG6jpjsIPWo+Khiw9kHtYGDrsm4sEE
	/SpkgUxoVtDpg6JnJCUuciCfcWWeieSo3MLYBhV0=
X-Received: by 2002:a05:6512:4011:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c33a8b0c3emr6418860e87.4.1796174663774; Tue, 01 Dec 2026
 17:24:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin>
In-Reply-To: <aw7IZ8i6pz9yHEYH@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Wed, 2 Dec 2026 09:24:11 +0800
X-Gm-Features: Aa3M54pEbFZf_THsadMOFJ7d6oxZzsnnbHSuijdhoQnCVx0gMeG0XU5rkOtdhvI
Message-ID: <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: multipart/alternative; boundary="000000000000c9f6a606619c80d1"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: C8A56140003
X-Stat-Signature: e7ugx1wwd8f7torwzwknpcj4x8hkbeee
X-Rspam-User:
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796174665-621615
X-HE-Meta: U2FsdGVkX1+fXTh2uGwY/47za+c3g8w/UF9RHEAB7oZRrFUzWzla6igD3NYE0VyS5YODlaIcGLSHeT9KY0B7WjUGqMg6tiRzO//bS1fLzFSSqsba4+SgzkDqio50sIUbUshb4ljIS+A0bsab5kd+TrF81R40YjGBq/nq5Qkyj9I47xVdCoMFTCdqj7RbpkGArME2SmSwkF2l2CVE4Rtq08pNn3GFjEZoErFt5kNVKq6a+0hdBAfMgKh8AYBvAdyU6uAYnnVhqSVEfYqAswRIlevwNvL0Z8WZS8ZOZS4S0U9WGpHXDCbfVOx5RFNOxoik8rO4ELfnY/tkONq6+WX7d5jom4fGHuU+3gQaU3n6ec//TmBtgl8IXGjIN7hyYoDMCBcKVREQIgf3fKxtCdVWejHfTNmVtw6hLYrJ37G+RjjIK/44KFf58ousZP6H4f928USKz4rHG9j2ORmJLbYKbILJfDq+ryLS/DRtU2udtcA2jIZCMb0RzyRgnf3p6v8Bx2Wqh0YRLmzj5GAu1bzS6tXEd+PenSWvenQx024usNRiNqBamvZFhHIRVkQB5iCRtwSkAdqdxOsDomoIjKHc9PJCqSc9JVNhPu1/hYWghgpV2YM+HwW+8AChKrDwiYGIdXpcJk0ZAts3lsvSOjzYAEVq6acHKsXjscd3niPQ6mffWGgkQnuyNl2DNVRZxFZrFXZuO7Xb3+u8NvORVsfPU8uVYme48DKA2p5CpqxAyZOR7YlCPfV/qswm2sGo80wd4dR6+mS3GpgIUG4bCkmVN7dTXofamWSp8dm6rhO3xJnlXPQgSahXQ5Qki4ouODD3R4NyctEsISRK5NAp8B/nMOvnRkyER5gzpPwP7eIL8xa4hHtnSKAUElCpwzbkbMGscF6sqWSjj9v105Kbp5cHg2nf2dup4rZHAWbFL1aXBbovAkGLVnqJS892L+F6ZkBvDfGE18kgNquRZcP5GQ1
 u0vTHpF6
 d6wdFpXK0qim2OSVANBonxw0qZIoKabeP27ac+F8767jEf7fqxX7zyfoPfg1WssXBVwUQ8NDWfMKRtRm4WP03HelHQqCGzRqYGp38L2eJnathGY+nLrDC1AKKYtKlVCCeikqtUJBoxwBNPK+bXqZEMFry/YMXF+FI/pLqJKPH5GOUdwHfSUzBZc02kH3lHeYAxz5qoCGj2orcGzrLFbGFHLr6yB51sgrAKdLlwAcy7b/dyI6IPI3PVPaZq+fW8czWS1JQDjY2qgmqqccdR3NwTB8vZh7y58Rz72JkFmTbyeq7rFiE84Xy/aCJS/nfe2HOk2UvqOyis8M2JAM8ebkMZEuxHQSpX0QtrbRT1QcFCU7hG9wNos4FkDjqcZyu8IMaH9TNCKDrQCMh0+Xc38JgE7fvDpn1ssbWRUN+Ao6bQiSDi3XimyVYoVzDTx4VTzb4PYxEVHbU4eeOF3KtQ+y4Hce//zuJOR+P2k23CXFz6/Kqh51KAU8MaZBk9z9l0PGoNuZI+oznhJbRk2e+a087c+M/0niQoI97GdXvLsy5WB4EeoYX8JLHZKpYZfCsft7HaZqLdllbAHLLnuCrX2qUq3ju8zTpyumyoxS6KnlVZUiU3bYmLdab+Pmv7wP1wyyklnnGRLR/DKbPkOTiUvrJjh+PSb2ShorY722qX1NdRpBu8fhA2gCiK+aTeOyT6of1R1B1Qju1Z8DHz7udM75AmIUkBpZKzOAZhB9VH0iQx8isMwq4aERTa77sBohdOSBut4lZdIGdrFthka3AMyfYYCqnibdyhHsB1vYR8pr8pcg5Hvw81VgEpj7/JUTfd0FK4ZX8V7+rVchzcXkxSm+89LRqmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c9f6a606619c80d1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Lorenzo Stoakes (ARM) <ljs@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=
=E6=97=A5=E5=91=A8=E4=BA=8C 21:24=E5=86=99=E9=81=93=EF=BC=9A

> NAK. You're not doing this. Any of it, sorry.
>

Understood, and thanks for taking the time to reply.


> On Tue, Dec 01, 2026 at 09:11:31PM +0800, Chuanhua Han wrote:
> > A later patch makes the MGLRU aging walk lock VMAs one at a time instea=
d
> > of holding mmap_lock for the whole mm. The walk only tries to read-lock
> > each VMA it finds under RCU, and skips the VMA if its lock is held for
> > write, rather than waiting for the writer. It does so in two places:
>
> No.
>
> >
> >  - While iterating the VMA tree under RCU.
> >
> >  - While holding a PTE lock, inside the RCU read side critical section
> >    of pte_offset_map(), to hand the VMA lock off to the next VMA in
> >    the same PTE table without dropping the PTE lock. Waiting there
> >    could deadlock: a writer such as mprotect() takes the PTE lock
> >    after the VMA write lock.
> >
>
> No.
>
> > vma_start_read() does not fit the second place, and is awkward in the
> > first. When it fails, it leaves the RCU read side critical section,
> > which the PTE table mapped by pte_offset_map() depends on, and the
> > iteration has to look the next VMA up again. If the VMA has been
> > recycled for another mm, it also mmdrop()s that mm, and __mmdrop() is
> > heavy enough that vma_start_read() already defers it until after RCU;
> > it should not run under a PTE lock either. lock_vma_under_rcu() and
> > lock_next_vma() build on vma_start_read() and, on failure, retry or
> > fall back to mmap_lock. The walk cannot open code the locking, which
> > relies on helpers private to mm/mmap_lock.c.
>
> NO.
>
> >
> > Move the body of vma_start_read() into __vma_start_read(), which stays
> > in the RCU read side critical section and returns the other mm through
> > @drop_mm instead of dropping it, and rebuild vma_start_read() on top
> > of it with the same behavior.
>
> No.
>
> >
> > Add vma_start_read_rcu() on top of __vma_start_read(). It returns NULL
> > both when the VMA cannot be locked and when it is detached, since the
> > walk skips it either way. The caller mmdrop()s the mm returned in
> > @drop_mm after dropping its spinlocks and leaving RCU, and, as with
> > any VMA found under RCU, checks that the locked VMA still covers the
> > range it expects.
>
> No.
>
> >
> > No functional change.
>
> Not true, you're creating a brand new API and expecting VMA maintainers t=
o
> maintain it indefinitely.
>

Yes, it does add a new API.


> Also to give you free review time.
>
> >
> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> No thanks.
>
> As VMA co-maintainer let me just make this simple - I am not interested i=
n
> changes like this from unknown people, at all. Sorry.
>
> LLMs have changed the landscape. Do smaller changes first. I have no
> confidence you understand any of it.


I did use an AI assistant for this series and should have said so, sorry.
I'll start with smaller MGLRU patches.

The mmap_lock waits behind the MGLRU walk do cause frame drops on our
phones, so I'd still like to fix that at some point. If the MGLRU
maintainers have a preferred direction, I'm happy to hear it.

Thanks,
Chuanhua

--000000000000c9f6a606619c80d1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Lorenzo Stoakes=
 (ARM) &lt;<a href=3D"mailto:ljs@kernel.org">ljs@kernel.org</a>&gt; =E4=BA=
=8E2026=E5=B9=B412=E6=9C=881=E6=97=A5=E5=91=A8=E4=BA=8C 21:24=E5=86=99=E9=
=81=93=EF=BC=9A<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=
NAK. You&#39;re not doing this. Any of it, sorry.<br></blockquote><div>=C2=
=A0</div><div>Understood, and thanks for taking the time to reply.=C2=A0</d=
iv><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
On Tue, Dec 01, 2026 at 09:11:31PM +0800, Chuanhua Han wrote:<br>
&gt; A later patch makes the MGLRU aging walk lock VMAs one at a time inste=
ad<br>
&gt; of holding mmap_lock for the whole mm. The walk only tries to read-loc=
k<br>
&gt; each VMA it finds under RCU, and skips the VMA if its lock is held for=
<br>
&gt; write, rather than waiting for the writer. It does so in two places:<b=
r>
<br>
No.<br>
<br>
&gt;<br>
&gt;=C2=A0 - While iterating the VMA tree under RCU.<br>
&gt;<br>
&gt;=C2=A0 - While holding a PTE lock, inside the RCU read side critical se=
ction<br>
&gt;=C2=A0 =C2=A0 of pte_offset_map(), to hand the VMA lock off to the next=
 VMA in<br>
&gt;=C2=A0 =C2=A0 the same PTE table without dropping the PTE lock. Waiting=
 there<br>
&gt;=C2=A0 =C2=A0 could deadlock: a writer such as mprotect() takes the PTE=
 lock<br>
&gt;=C2=A0 =C2=A0 after the VMA write lock.<br>
&gt;<br>
<br>
No.<br>
<br>
&gt; vma_start_read() does not fit the second place, and is awkward in the<=
br>
&gt; first. When it fails, it leaves the RCU read side critical section,<br=
>
&gt; which the PTE table mapped by pte_offset_map() depends on, and the<br>
&gt; iteration has to look the next VMA up again. If the VMA has been<br>
&gt; recycled for another mm, it also mmdrop()s that mm, and __mmdrop() is<=
br>
&gt; heavy enough that vma_start_read() already defers it until after RCU;<=
br>
&gt; it should not run under a PTE lock either. lock_vma_under_rcu() and<br=
>
&gt; lock_next_vma() build on vma_start_read() and, on failure, retry or<br=
>
&gt; fall back to mmap_lock. The walk cannot open code the locking, which<b=
r>
&gt; relies on helpers private to mm/mmap_lock.c.<br>
<br>
NO.<br>
<br>
&gt;<br>
&gt; Move the body of vma_start_read() into __vma_start_read(), which stays=
<br>
&gt; in the RCU read side critical section and returns the other mm through=
<br>
&gt; @drop_mm instead of dropping it, and rebuild vma_start_read() on top<b=
r>
&gt; of it with the same behavior.<br>
<br>
No.<br>
<br>
&gt;<br>
&gt; Add vma_start_read_rcu() on top of __vma_start_read(). It returns NULL=
<br>
&gt; both when the VMA cannot be locked and when it is detached, since the<=
br>
&gt; walk skips it either way. The caller mmdrop()s the mm returned in<br>
&gt; @drop_mm after dropping its spinlocks and leaving RCU, and, as with<br=
>
&gt; any VMA found under RCU, checks that the locked VMA still covers the<b=
r>
&gt; range it expects.<br>
<br>
No.<br>
<br>
&gt;<br>
&gt; No functional change.<br>
<br>
Not true, you&#39;re creating a brand new API and expecting VMA maintainers=
 to<br>
maintain it indefinitely.<br></blockquote><div>=C2=A0</div><div>Yes, it doe=
s add a new API.=C2=A0</div><div><br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">
<br>
Also to give you free review time.<br>
<br>
&gt;<br>
&gt; Signed-off-by: Chuanhua Han &lt;<a href=3D"mailto:hanchuanhua@xiaomi.c=
om" target=3D"_blank">hanchuanhua@xiaomi.com</a>&gt;<br>
<br>
No thanks.<br>
<br>
As VMA co-maintainer let me just make this simple - I am not interested in<=
br>
changes like this from unknown people, at all. Sorry.<br>
<br>
LLMs have changed the landscape. Do smaller changes first. I have no<br>
confidence you understand any of it.</blockquote><div>=C2=A0</div>I did use=
 an AI assistant for this series and should have said so, sorry. I&#39;ll s=
tart with smaller MGLRU patches.<br><br>The mmap_lock waits behind the MGLR=
U walk do cause frame drops on our<br>phones, so I&#39;d still like to fix =
that at some point. If the MGLRU<br><div><span style=3D"background-color:tr=
ansparent">maintainers have a preferred direction, I&#39;m happy to hear it=
.</span>=C2=A0</div><div><br></div></div><div dir=3D"ltr" class=3D"gmail_si=
gnature"><div dir=3D"ltr">Thanks,<div>Chuanhua</div></div></div></div>

--000000000000c9f6a606619c80d1--

