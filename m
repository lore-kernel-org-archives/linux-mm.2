Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC1E3606A6AA
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDuVOoB+
Received: by kanga.kvack.org (Postfix)
	id 7D4276B05B4; Wed,  9 Dec 2026 00:49:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AB5A6B05B5; Wed,  9 Dec 2026 00:49:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C1D56B05B6; Wed,  9 Dec 2026 00:49:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4367A6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:49:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 095031602CE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:49:51 +0000 (UTC)
X-FDA: 85523368182.08.D3581D4
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3685540009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:49:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uDuVOoB+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796795389;
	b=tFKRqoqQraZu/4sGYmHQqLOlVWOkzDe674DsBkDR2BoUj2d4jBnTWne/E2eFJDVazDc0KN
	w2c9b3kPkYOcqSHYjybiCcmaV4KANffiI8oaiaGhixsHKbtecdXBtslELcKEt8GJZumKf6
	sOW6+ZO6NlrGwc6fVKL4jAplWyUKNXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796795389;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
	b=mO89CO4mdBJtiB4uCUC6FNxEYy8RFenD6ZZdUgAdMH11KAXa1Pv+XgiHYMAEFaYUpTzz6l
	bdiZoq2DZmNZaCc5NsjOlxp6/ORo7pgCllcDH1ezEMtgqGq/CeUS1vAqki0IfpRSkNlykL
	Q6J+BvBUGW+T2dAcvy7qRLtSVWYwWf8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uDuVOoB+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e403so165357d50.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 21:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795388; x=1797400188; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=uDuVOoB+XDHaS8LLGGHFrLYxSrFswO5BL11wt9O89GM4gqhoWOKEepM+cBvpJzlRAL
         O7wj1PlcK3mB7BEUZ+nuw/0b4kPIyejITLfrFIAAvJElQPZ1kldzLN4EFCJ3Po5rbQ0q
         r2cH1rqVrL02+YNd4caObuNSj83r22aAtXVem36QG4Mpa+bg4qXxCGqfUpXTVOcDUMaz
         y8DCYrxHQqrpHy49H0O/2xNemtwBWmD+NU1tpeaXCbj53upsWiWPw1+yPNAkpaOX1vjR
         4IqUT2t+BRgRD+RjX8vIuFBxCxysXNA62FQd7dfpm5EOV9G+EAofyYwUi2zTk1DRDgqC
         3JLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795388; x=1797400188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=dWf7/TtjeWjwdlV5gq2PAkUhkjk5LdeTUHgHmljYyB5ohL7Ui1rSUTOQHLgdknQJey
         Cz9scmhUNiOh6YUF6AdVWMIVGHIs5/oe4cFKjwzb8j+EGoS6AUTu6cGigD3zfkh0Kp93
         4TfiGODN+4RFM9y23tAZAdxB4BuuLGv7SPb1TXwB9tJRnOdy0aWRHTh2mvDomT5Gnwxt
         7LFyVKMTLc8DeB6LIo8KDnRQ3RvnBSqWz71V/IQS6Ev+n13EzRg23VWcWE0yQ2qgqy6Z
         iSte7NAUgoRO8+XYvaCZiPIouvAmZVPTlufVuyxU6isRp/qyIa6xw//ZMh5G9/blUw50
         mYRQ==
X-Forwarded-Encrypted: i=1; AL+hErGGRpMfDnsz0seacUYInDiqJBcTO4hvH7HYTMDE2Pp1kq8h28OkyZZV+pJnc0DrJpopGFZX84NtXg==@kvack.org
X-Gm-Message-State: APuU4Z9DRwV/dSZdm86fsN6tpefvg9LW0548SHOLnDU7Odhz9Qs9q7xW
	WpSWMLcvAoEAqJWEuA8g8R4y8mExBvKRKMhj+CzoiHyietVPLWV26I8=
X-Gm-Gg: AZFdTZezQw677SxJSCpfyV7T9zqHd+KXVdjUJC1MXqVG64Xd3iAVnRzwXWX7Lwhw6T3
	wLmK3FjdIennEJ5FpsDLPF/LuT19zvKQH8hAz4CQ9fzHrh4CUfzTE0B6toGom3jBPlfYK/ViwiK
	R41RSAnODE18GXm3GDmHt5W24jAru7zkIl8BkPa7Osfw854D2vV01oH9zMu8nz44IeO7C0STOoe
	SA5ZuR3ALzHhgWGC3G+zMq0FrMgsmCqa7QYE+zXmUH8M7N4ZWqQ5XYCkPFyyqf9yignFcCEXBlm
	HqSgK/X/41KKkt6QbNnvmo/yT10oaIC8AfyyirrLFghtHfCusm7NTI7oaAmijkcDrYtfy3umcvS
	HE+/rGN1LjukWgq/u8/IGu5DPWygLY+kVZNV8jWqxz3EbG9JxbYcqzr+t+1N86eKpMRnWy/r8cX
	llKhp7f1v1NKXSS7fqRAcWrzSA0TUbJrBtfngCgwq3cbSSZZmDmYxL91y3wXmOwFHXsHflyn5xp
	utEO+p2FGCEX0H+6yRlLaJtXoLFJa9nujOAVLl/Neu8jHdbZ5oWw/wcWBESp+YLtqKPLv00jVbV
	te7oyrApkU6fQUAZvxL5PiNtmLVbOp7ZAchAWR1+jv7OsqT6bdWA8otOu1uzE/h2SUeL5GMWkw=
	=
X-Received: by 2002:a05:690e:1384:b0:67b:f394:1d40 with SMTP id 956f58d0204a3-6802dafa646mr683851d50.50.1796795388220;
        Tue, 08 Dec 2026 21:49:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:bc48:7892:6a13:5891])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb138besm879658d50.22.2026.12.08.21.49.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 21:49:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	SJ Park <sj@kernel.org>
Cc: Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Tue,  8 Dec 2026 21:49:44 -0800
Message-ID: <20261209054944.88433-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pijy8s33urqdpdrqk8nmnuh4wet133sd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3685540009
X-HE-Tag: 1796795389-698588
X-HE-Meta: U2FsdGVkX1/uVN2Nn4T0etSuAMfBwkAuQaGyG5kLvdSU7I0+s54ihDhSWUwuqA7kfyD4BlMnfGoVYIm6D6+0yS+3G9WrP/KAbyitML09ZF8zLtW8PAfkb3HGEn19WBhi8+00tnXvQBQazteWLi5MsGPAo3/9TMgK8N6FENnFr0tlHwVH8jjN1/l7z0sz+wGcAINaro2lL98BFDgwyWZXN4Jd/rOoXtdurnJh5j55QjsJEwhgj0SeilQN6pK7dK2ZyTlLpyNQ+4OCcapBytpI8zKRp2+BsEgq4pv55IrQSD+g0tNawClhdZfGd9ZTBNtS7wwM9761AGGMaCFKJI1SrUzX4JQZEZo2RM+GJPZBiE8OEYDq7AzZ40XEZb9qwGMaql7RhFH0I9C0WSxHOOqF43YbbZVifhFMJl7+2OGpRe/CVQ3kroM4ETn7QS/oTM/9cn2UJYCZrYJhkXgKyOT+N1g/NamYjTNAx/C7k2wxqzH3fbakqzAroxpJ7T/OUMq/Mw6BkUzdDSY4Kc+D3aNsEquiakJHHsWQjNlcLBxv2aFo0GWRof2AYxkEUpjvUYSNGFrzo6P/f0anpt1dK1U8jh/+7WqbqinRquMVooGEK2YWLFsRYgcpCrEIa5QQ/KsvrA8WJoHksXWWC6ZmvCNfvXLz03DZDIvw2gws43l7FQBBgtE2Ugc74I9PbIDaLwMUe0FSrTp6ihPy29HmohPof0z2Vxnz9j1qxbKEnp7Sgl9WQjnpOEeOo/QIpSVssqbcosu+xIdaxaHng3N9YdFtZNcMFeWo55g3Sorv2KK5y61m/EKMgJwnpWTxUOBxGoNE9v3W16n7oii1wR+wNZrWEOCZDRizha1yqjqAcgJV+4THL424aoyoMyeg7BzO0eOgcm7eef5tMLIXixmnTgnJc4f0SrJ/7x3uBENwuPjb+uFRnRS8iQ5dkhqVt5MSIUI4Cgqfv+/uB30eF/Dx6sg
 y3PhPe8A
 7ArK7bP0h7Z7L/FEXU7OVPfLJ1Es2Y+ZMIO5R0pYcB4hK0dTVuJkA79bDaRaP5SbLTy9i08dzo4Q90g7B17aQ7tQUMOATrjCixuuSZV7RulJvB+TqMzHQv3uY67Ui4WYRO77qi1M6ayHXxbeBHjGHWnBLFiPKjhhjaeG0K0pV1N4pKu0dP7d9W+/A4PiqMgm1VBicFLnMzpowMAsYCV/ltYYsrsA+YsoCYOcNYQK6QnZP9FNf351Ojh1POdAoh44pPpxirJvOj0QIRlkGxcbppciDMCDe2xgvsUWsYvBRz51Jw8M9pOLEbsdCEXVTthySBfeo9Dqi7cp++AkWxuvrhP/zWhsCMComqsWN8m6npJgib7SVhgfYgUD1YA6mltBYOUNs0l70MglMW9+L8K/SWt5en7FmEc0UNjw6CUpySRjX7T3Y0QnXr3Wi7y+iGHL8wC12GCa2QqVR+lNWz3vzAGClgP9DKOyGQw+TkxXHe202RuZTXOq0D4r7yBHGShBYDPc91GZRUjPE2D+N1I02/MYh9doZDOo9M6dtvP6GXUFJdBYU85zIZzSCHV9pi/xQbqhEsDQQ1bMpAm+p4XwLAD26Uvc96rAE+14Cn8/uKfrSnjLB4FLB8GBggzP/OIb9QXo0+i7vBwBzS1pCBU44mrJTB6LLZvPoK6fu03XFzOzxFDMgRGghnlVSnD8q0Ytlr0+uQHyLWZ/buJ8sH5AkQUE9P4xZ+2ATnvs84UqXbyjw++OCF73hmN6etnyvk9AyVEkNzKf+fRM897M7YGV3Jmq+NQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 16:11:12 -0800, David Rientjes wrote:
> Davidlohr provided an update on integrating the CHMU driver with
> DAMON, noting that the CXL portion is complete.

Hi all,

Two questions before the next meeting, so hardware-sampler work
converges on one shape rather than branches.

- Davidlohr, Jonathan: in the CHMU driver you plan to post, does it
  still deliver its records through a perf AUX buffer, as Jonathan's
  driver does [1], or does it move to a different interface? With a
  port of [1], Kunwu and Lian's perf AUX API [3] and Kunwu's DAMON
  AUX backend [6] on top of my DAMON series [2], the reference in
  [4] already delivers CHMU records to DAMON through perf AUX.
  [4] combines those pieces in one kernel tree with QEMU CHMU
  emulation, as a reference the two shapes can be compared against.

- SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
  3 [5]. The user-report series [7] has now landed in mm-unstable.
  Your guidance would help us plan: should the hardware sampler
  work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
  continue in parallel?

Thanks,
Ravi

[1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan.Cameron@huawei.com/
[2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-kunwu.chan@gmail.com/
[4] https://github.com/ravis-opensrc/CXL-CHMU
[5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
[6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@linux.dev/
[7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/

