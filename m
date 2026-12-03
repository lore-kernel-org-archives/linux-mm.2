Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F461606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CYH/mfl6
Received: by kanga.kvack.org (Postfix)
	id 3BF176B05B7; Thu,  3 Dec 2026 17:12:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36EDE6B05D8; Thu,  3 Dec 2026 17:12:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2103D6B05D9; Thu,  3 Dec 2026 17:12:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E27846B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:12:17 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6B77A401B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:12:17 +0000 (UTC)
X-FDA: 85504071114.29.1636B6B
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7AADDC000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:12:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CYH/mfl6";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796335935;
	b=4W+rfelC6LCueneCZYTrViupVQBFsAiEGpEIalbsiwASgjwOS3JCqKTfoq/pLDWbXViVKJ
	uR20weVXmzeTlEIMr3q2+rT9SlCtbdhjwm04WG2ayG9npiyYI/EImTekFnh55rT1lbEDw8
	x8l3IhuIPjJbmJSJG1OWH1rngi1Saoo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
	b=739IESGYWsJeSpgNfd/mZvhfCQse0GsvEm96z9NLxk4J9gkRSOxZBfbQMUXHGVlyWc6HLj
	hthYuSfWlbat6D6h3qO76ONID36/RSnfbP2H7xavvY6G2JHZpfqlfhUSzvgWd6PDPcYip8
	kcpduCmfLkDrKwffgW3TD4/TJfTcc9k=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CYH/mfl6";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ad5529ae64so1905631fa.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:12:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335934; cv=none;
        d=google.com; s=arc-20260327;
        b=FeCiyyh6Ipvsn0dJCE6MB/BWB/LyaNJWhhRwSn7VmfaHb4K0iasFUOML4FtJmuOWzj
         qtomeUghLrQEm7PzI69W1UnUj0UDdd19p9Kq4GeKHjQl0/J2ip35zvnN852A53P++d7y
         MKnBcQgsSRRBO+gd6kYSZsyktJJuZu0OlZXN7+djLw8anyn/mS0eZrnLNkrZ7cQtrHy0
         zp1q89KZatOJxULuiCwMmN5eJ3nXqOJARcz17HgNoKO3hqTDzSh7BtAPJhE4Ry7mSXU3
         UMosgmJyO+9ufYy3ybrPRHsARRRYc2vqNSR8/MQwMdGNfHnOQYb4zUSpUi+RsDmIU805
         geYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        fh=TSlaYU6Owm8QI5IN55GjNRNjneRy3H2Ty7xs/e5GbBA=;
        b=jfKwckAyIkS6/7ioVZUZ14Dd2n03HIBH6e0HoXDb9u6+KI0XUPqUJK0ts23umDRjcA
         cYa6GRd2XRwqJ92G7D7V1MubQv68hyJuFWdarH6E+CYmeqG2R+mM9//3mgCCG7O+wZOP
         7MbFByvEuGpIpkShczcU0DuygUYCbcvPNlRvewgVOoMXAjIKlTrIKcw3RZEy6oHrEDjn
         MCd5D9atfWeTGSoLwK7Jp67mt7dRZlDRPgycMVyxkOLkmuwtuU5CKe8ibfjazSJc9YyC
         FS1GfVfw5YGbzQikEwIe6o+fIVrUnakjl8WS4pgPszOHoUelgPxVb3hrk2uL4PSnqnwb
         Rdvw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335934; x=1796940734; darn=kvack.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        b=CYH/mfl6i1Wx7f43Nd50NRP43CDWIFB4piZ77+IuIQf57cfWNTIU5TOPROXeytuvmW
         tBlBerJSSbyytkNyU3y9ZMLqfxh+Apj0+78sA/JCZ2IoU8pnmRtQh0Eo2QVN15HORAi9
         f+etXrIVja4p/Im50HyPmcdU//PChDn8kye1KUhTt/QQdlFmgerY8vHnaw6+Xl8mj7Y8
         Ec4pUOcXkRNVRyAkabj1i/qRrKcGx81uYolMzkmME9RWS9GptOH0LHKvz584x7T7+R7g
         zrA35p2HQpz0u+Szjz+cAsZk6DaMEWcqdr+4K+Nm/u1zNT0CfN1yMpdNwOsmPsS76ci+
         aXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335934; x=1796940734;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        b=JSVkPHaCBK3l7tv1h47CZ12WuS66Uw61xEKRdaT9Jv3ciYGBMAgsmx3/Vi5ivR8pZt
         b2iP6O1QnbUKPnjaX7oIAMOTx7YTEL8So36rzjGO8cvsOkiJ3JBxXzOXv3AXKa/qCWSv
         O0Mktg4BG2ZniGHvloTuU0aeTeNKZhleXtSGSXny8mS4FwQk95BXMOgHz4kVnO/9KFeE
         eFnYCC1TswLVt8HlT5dj3o7SJ2Tsh/S/ng7lFVUe+AEc1xQnArz18dgQGAr4iYAnEvix
         +Ncc1qidvouvbLh3ID0Ky2cXOTYSA6TlpATAkLWa0luRjSVm6lVLpFg5r0u7ZQn2zCbW
         oHrQ==
X-Forwarded-Encrypted: i=1; AL+hErGBNM9x3REMgtVdlq5IvZemiVfBS16Od/73CVbBK+KNX191TdQDvu6+WvR2vnJ1N/Ot//fdcUW42g==@kvack.org
X-Gm-Message-State: APuU4Z8HuRjNyzyrNWtfAaFBrGNNN4OcgsXbL0XiK3KLO4waV3swu/NI
	nlgWJLQYXqfF4cEHFehe/g4jqelCt2k2mVbZ1cgYWq3n1MvEa3uGolM6PxXnO7zyAAyTSHTB4dh
	j1RHXjbXdwYGjQ3h0F9JqEk+NkLWAEFc=
X-Gm-Gg: AZFdTZcWaH9x7A2reorQE2KiXpm/YnoeEXy7kFf/grtMMEi7DVtDl6VkZfW7kKDN6VH
	hOHQ9B/TIHPByx4tIQggR653/lacqwSArlPFbxw5cHLOu3PNZB47sZXAKMZGPnZuW+UhpkiZVtD
	WY+1FHvj3KAdEFl45WJjkEJwzwF5YbmxemYGRz90pH0TmEZwxuxV5vcpdiLzsmvV4B0CXZMMG6X
	gz7ipmjT9P2QIlUiUtTcebH/EVh/ebuCDOuswKxWP4sTFCfWgYkgo5/u15rUlybcMgBqLCMNwr+
	dckfE2WeBLGI3Egeg/Jp/Qy0ibpf92zDrrq7s2ldoGxWcL7CmauhW6DqRU0PL5BMHrDRwFRiE/j
	rFPhjd3Mg+m7lgD9OCgQ0p3n6y00zT//FMh6Uyv3N982ACyoLM1sh4FbOoqVVedMYnZs4UzNfN9
	iihiX8s/fQwV0YyYCTeGDR1MTdHofcMRn/7Qq+msSzYh2XqzAWTmOv
X-Received: by 2002:a05:651c:1b97:b0:3ac:e24f:aa11 with SMTP id
 38308e7fff4ca-3b0043bd7bemr512961fa.7.1796335933411; Thu, 03 Dec 2026
 14:12:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
In-Reply-To: <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 15:12:00 -0700
X-Gm-Features: Aa3M54rA7buOoyOSs-DLcdVneYkzDYdzlsc2s2aVWKimHxbMbByAQ1MPXluKu0Q
Message-ID: <CAKEwX=Phs=ymb2pEyTfKUUZWPaS-nH59ba1CDm7Hsxf+cHPXww@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Kairui Song <ryncsn@gmail.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: bdgtwdo784m5i8dygxc9fpq88hpqtozx
X-Rspamd-Queue-Id: 7AADDC000B
X-HE-Tag: 1796335935-614702
X-HE-Meta: U2FsdGVkX1+bBgyFuVceVhIjCA7i1tbEqrk9trUtLhpe5aomDE4984CeUz6pJX6SsIIgV4PR0VAHHoW5SEn8R9GbUvBfe2C7UxyjKP95XnhRJ11LXCk54WCpY9jhv5H13SXfWq4/ztB+uYDk/Y1yS5Q+p460xrQ9W3AOu5uBtwYzYwiRHQBJntwMoQhH5q5zCc24FTVY3xsz/VRwly1gqEW2ws7HgAN3kVuFjeaX/w2ZTOOkk2Dew2Q69IRuwIF8q1TzLpvX0NQqyEm8Q7vIauY1iYlQHZCEX8c5O9j4mw2VL6Q+Bas05f31Nj+IoPgt/gtrj0WT17+rQ1J+PBd7JLOK54gfLZulf/2HkrVJVchhmxhPjGviqQGb23Pa/K3U7PaqznPwv0U/8RC/ozOQF1cxcfvdhHGapxLa8YVyFHJiK9CHiE3JEydlYx5GjeSTKWaThS4529/07KjvX2ij4B16fGjotFIQnmPdUnajXI8Ipdo1I9Dl/id8lk2zeyxSyYoKldGyDTYMPEKCQu34AFzPDANdx5yGCV7j2Tr94GvRZlItrx5k5dfb3xMQ1wsUfCnduzfTZxEJMEFNl/cq3CL/9DfoIV4hHvf7H3uxvOz3vBTxKa2vNT3Qz+agrsXwvdz/G4PI3al08VsHKKV3QQGvUVvkSe2kMBZZqO1PNJ7eAxQL5cxjHTKPFHHDOmnF23v4WWdiQ4aDtawWD2+VCs2XSm1l0i/uuTstzL4+3u2tiLE9HgAM0Q+bcC8gTMi4/RheHqogrIfJGh7b5zm+M5X50ehDsjgjg3VfXN8Bin26SiBmqnw9Nnxu0ZYfTvUSf6A126SihOAhs9TDP8psapVXJMTf86jWBc3dYpYymIxw0iqcQjuCsxIC+9a/kvZRwRV9tXBLdyQvfO59UNV0Uu5jPkXSXthlMZeAahzJ1gbAeqb/MMwRACyuWdHwZK6p9WzhUpJ9RoceUcFRgKC
 +9AdDJ1G
 JSIyvN5GMFMPIrkWbeCU0kCU7uFNO7UpBBf6zey35WNUO7heCHVL7N6aZtL5ZVSd42inK4Mm2Pc04CIhCpdQPuFF/+2ouNvlHGJE8WzTIo0dw9w4DbTy7ReXXodohg5vYSzQWNF5W2HFANXmZiMTRZVVFgxn5TQB7EwMjBLd0fZP1Q4PaNrb8fCM9BbSr5RuuTjtYrIVCnllrJDYoymjqvKIh9fKPZysAKSoiHO0Ie60wEIahBMury/xI4WMrM83/tL2jyb5ZI35Py9jURyTg1tEBsslfJ9aBAPeN90e1IWnFA01vvf3jAiibCvIOznoJpeYQNGsTv+EGvOChkVswT8EhpDlKEp+V1E6Up91UgkjT+hAQ39uAPLohJo5cSZt8TxFWx4y5yrYPmllSEGtEstnHO7mY1IbharvraiWl3Y6jUeSMG8+Zz1UdYa5J8mqGdX9UNdN2FQz4ayHF1QUpnPFvL/pfi4+J7uEtLL7zyL99Jq7IFk5aIzHmeE30ujqstXI/YRQUtu0YPOMRe4wkKAqPVkA+e0xM+RXthciB8MDBJTx/rw7YgyIvBn0FHwdd1h6QgKSBg8rMk4RTPIfrurEbwXWTHJQNkZLvfQdMQq44cWiojByo/LujQFBo945kdPziI2NM3bm2LRENiPwBEL/pMRG+c9Zjm6ZbDeSnFicwgZXc1OKqaaghiUB8aVTkIytQZzaylMG3cSglqxxJxA2OET+eivPVmod65SfFntgk3PY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 8:31=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Hi folks,
> >
>
> Hi folks - thanks everyone for attending. :)
>
> I summarized the points we discussed below - please let me know if I
> missed anything or misunderstood a point.
>
> * Control interface: Google is interested in a knob to cease zswapping
> (which already exists and will still work in vswap world). Kairui has
> a use case for remapping all swapped-out pages.
>
> Vswap currently bypassed when zswap is off; per-cgroup selection could
> be added as concrete use case arises (for e.g migration/compaction).
>
> David objected that a virtual swap abstraction should not carry a
> swapoff interface per se. Folks also asked whether making vswap a
> mandatory layer would make the implementation cleaner (Nhat will
> explore this direction and follow up on this).

As promised, I gave this a shot: I took my vswap patch series, and
build on top of it a couple more patches to make vswap mandatory and
rip out all the shared path. It massively cut down on the amount of
vswap checks (the only ones remained are allocator path, for the most
part), and has a -500 delta LoC overall"

https://lore.kernel.org/all/20261203220010.1302207-1-nphamcs@gmail.com/

I then run 4 benchmarks x 4 different kinds of swap backend (zswap,
zswap shrinker, SSD swap, zram). Numbers are in the cover letter.

