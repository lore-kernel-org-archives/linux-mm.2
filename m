Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2A08606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLyXADMD
Received: by kanga.kvack.org (Postfix)
	id 44D176B05BB; Tue, 22 Dec 2026 16:02:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 424D36B05BC; Tue, 22 Dec 2026 16:02:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3615F6B05BD; Tue, 22 Dec 2026 16:02:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 826E76B05BB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:02:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 853E180488
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:02:33 +0000 (UTC)
X-FDA: 85572842586.08.5D5D287
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9D529C0009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:02:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VLyXADMD;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973351;
	b=K7u+Z+SMaF0OCbppN5+WWRsOgRHRwk+nnxRVfD9MRp8ZpYEiWHecnNFcr7e7VxBjc4FVGd
	15PY2KjeAE8WyaHgTCB8cskr381pnl1VJmryukbdrchS/7KxObfXj85Wdtt1B+UdPhzxmz
	p2dd8+uTV/3J+vd0P9PpKlrC2dEbDJ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AGpYNZ3E5IY28WCTOC1JhEFqWN3dJMTCiND8aZXW4T8=;
	b=4Shbplbi8U978Jxr+x+37K4E+ZIHXgT6Bq5R0pjtv0NwvM4nMrysXNwvxOVNZATT4qeV9G
	YuwYQqShdpK3r+sj0Z73GqmsoMjF0s8EH1nOJ25C8gQLDfCp/elv4nYrgomGSK64zUZnc5
	GzvRHzEJEhEoXHxfUNohGICkFzYguf4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VLyXADMD;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FA7660574
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:02:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3C31F000DD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973350;
	bh=AGpYNZ3E5IY28WCTOC1JhEFqWN3dJMTCiND8aZXW4T8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VLyXADMDu6UOKj16U67aOWnDkz2ECC4Z3ABg0u/sHw8PXkt/e09NBYw1vXlbX04mb
	 fYXmnQgVHapd6WeLh8K4tGKOCEQJ6eGG3YS6r54QOmlWRJk+WWCU12Q6TAYwNbW+yD
	 WPv69L/utoNOEfS5o5/IbpxQ3IRErNWSyqOBp9pYiBzMLpP5TIidMSm7hmYdvuNlw/
	 BKHrRJVUSc/ihq8v1WXmpsJ+sUQTj2zcPRzpAk8f/2AGosmYZZ85pVhL3PzudEflLE
	 UE7oR+yUh94UA0Lm5m8mPcfh0pwjKFx3jE52rI1N8QweapvIHuBbts2QarHbeKSsvk
	 UgV+xB1YNGi2g==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93a40a9a01aso192283785a.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:02:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYUI9ikVA3+/cSI2yoOdtwtqTYK5QlQYhddspssGGYVOLGJMD7u7Ut6BMCKVxCep5OnP1adGFaMg==@kvack.org
X-Gm-Message-State: AB4q+uEnCSHkt+gW6ghqXQfoe7DnBoyEmSL2QCetR1F3rqu/JGfpTPca
	ajv0AemuDk7wsC0rn+INhyFKk5mhWtJPAvAh1+fAQXaDCky7NWpmVAhDei7zeF9ktiy7qOMX/Vy
	GHXuqpv+lbpj9wmjj/wHkwL0I1Vu8gpo=
X-Received: by 2002:a05:620a:4042:b0:949:5cb8:6bd8 with SMTP id
 af79cd13be357-9562be121fdmr601995885a.22.1797973350246; Tue, 22 Dec 2026
 13:02:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797540904.git.chris@chrisdown.name> <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name> <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
 <ayrHA6xJEcxwqcbu@linux.dev>
In-Reply-To: <ayrHA6xJEcxwqcbu@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 05:02:19 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
X-Gm-Features: Aa3M54qhNYDhDe_FXtPntU_kzTWPteVXlQtaKaIa7Lld5St1_T9lVNHbU6epxL8
Message-ID: <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton <akpm@linux-foundation.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Stevens <stevensd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Thomas Andersson <thomas.andersson@gmail.com>, Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9D529C0009
X-Stat-Signature: 4dtja4be98jsamtn3coyegowck1j6y6e
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797973351-92464
X-HE-Meta: U2FsdGVkX18be7K03XU1lgkxU9vbrpjiORXgatVrw/8z18rPUCSU0rC74NssicOsCFXYjqmZBrGf0202Az8PTbtKlfuel8JmwXd7hhoQNXQAqIeEfeBXHFbmuYHnQgCs2JfOva9vTUj4vArII/Kwt1jqyZwpD8X2WjAzngxhwoALH2LdQuAeBnhKTFlSCZtJsIDuTTi3slSqyIyXWu11lGfd+fI6tQ4cvLCQnnpE5j6y99kh1S4cVkRVHGxdp9nHhlMO5AQSxyKsji5Hc5OeidxVloC1wD1+mvdImaOBgdWVmG0/Dm/6MR8vaae67rX/BTSyFrYSv/LqNRntORaCXoVPFfiSAIHdWi25/GDM6Jsbk/Rz7CU3YVphlM+MMR+b4dbEKax++eBhUHNEQ4LSAFhb0dx4I8Ng5EURD486eeREOTOWwMEdNeNv+uyX4moLRe3xOGZh7pmWitpH7+E1qm2knR5Ck0LAI0uapA5IXx1uT90ec1Vl/qxJejBIccuJ6F5jWkfTV+3SPFk6Hj8/zSvu3xcGxLBEh/S2L9eDN/Hbblp7qI9AONDlduPEIgvBI8hI45zkXWHuQ5iqLfXRqWn79WoAL0NZYyc+SYN4Bf0mQtjg6q3maFqb2MbJqvqX73lGd2fLA+QWAHWyzfVdm7gGyEsnVoN1W1BVS1fcxZmRjFvZ4f6hypmQB0ScpEGOQzfbEwNB9ovGDGyrrgZ30qUJh89JwBjMkUqiTA6TtZNyWthegs6IPC5YcHMdmcK/C9fkC87T84Dn17VLs41yPDG5XeFeNU2RdbRy5Fs6B0SgXO/rZb40q2xvpmwFFfenl4vZVeMA5GZmgdN5Y4JiMX9aKPApw1mRy940Ae27uUANaNXBRktRInDiIC5qkeaL6Kc6WfF5nzrQ3pOy8OcZP3ccQOJi8EcdQgK/cATHITkcOQqu+oelNa9oUCszQw8w3zk790xpnygiYIZU9Z1
 yLv5CVzn
 0y/kiXzO0vtFh3u8txEuya0zoRBrorxEkHITdhOuSkCueyGMSTHk11brJMs0JQE3kLh6qZjHPX/CH80h3EDOZ3+WFve9Xly7Pt/wzFG8GoKqPCoK/I9o+MLlFFg1sKU6S9HCoQVyKJGettK6Fztxolp6djE2A8e4K33rErVkObLuS/s7Cb0RZkYqclKo2WwjIOgZj4XwFbi3SH35eSZ/iKZjSInjLELEGyciGkXheFjXm6tIr4oT+sLOgmxBARkYx1s4Zh1lycNZa6TiD0usc/nmJqgRfeElovToNJuoNQH+bU0RSGm3sKWTHKEQ4QHCMCpTmCzLm9LNJ2zYM1agEL1l8wwJo4frSKWZUKD7nQGK5CLd1dECXEnkt6YBQz5LxSneAb2vyYpcMzn1eN1GvxyhWbPTGhKefX/JtdJVxfHMTKCpURwRcED0AMzYt22IHvh4mDVC+35l+zYtLdkaMz/K6s46uboLgmJYP7dA6/uOWslmya8zjBQTbFZ/Mc7aTUmlumEUQtBfna/WVsoCSLeAsBFzCD2Sbb5vdpiBCyHgTaX0yJbWN6+vIGR1qD9znJ0vdyA4LKM4stleOBNARYpUlLHbbtwRf6cLqjUM/ya3RxUPoeI36XkS6pCX8jdk6kvye
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 3:01=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> On Tue, Dec 22, 2026 at 06:25:25PM +0800, Barry Song wrote:
> [...]
> > Hi Chris,
> >
> > We've seen complaints about classic LRU on Android with the per-PID
> > memcg model, where a single phone can have around 1,000 memcgs.
> > To ensure fairness, a full walk continues scanning all memcgs even
> > after the reclaim target has been met, which has been a significant
> > source of long reclaim latencies.
> >
> > We'd therefore prefer not to reintroduce into MGLRU the very latency
> > issues we've been trying to move away from with classic LRU.
> >
>
> Just to be clear, this "preference" does not matter in the face of a brok=
en
> user-visible feature, i.e. memory.low. So, let's continue to work on a mu=
tually
> agreeable solution, but ultimately, fixing memory.low takes precedence ov=
er a
> possible regression.
>

I don't think we disagree on the need to fix memory.low.

My preference here is motivated by a real latency concern. In fact,
the long reclaim latencies associated with full memcg scans are one
of the reasons Android-18 is pushing to move away from classic LRU.

While we certainly need to fix memory.low, I don't think we need to
rush into adopting a particular solution. I'd rather spend some more
time exploring an approach that addresses both concerns.

