Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7B3C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXcDgYj6
Received: by kanga.kvack.org (Postfix)
	id 8112E6B05F1; Thu, 17 Dec 2026 13:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 782C46B05F3; Thu, 17 Dec 2026 13:38:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64AF76B05F4; Thu, 17 Dec 2026 13:38:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E5C586B05F1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:38:02 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7A4C51603B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:38:02 +0000 (UTC)
X-FDA: 85554334404.26.803768C
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	by imf19.hostedemail.com (Postfix) with ESMTP id 92E7A1A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:38:00 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eXcDgYj6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jinjooo0321@gmail.com designates 74.125.224.54 as permitted sender) smtp.mailfrom=jinjooo0321@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797532680;
	b=7FC776tK/NJVVG5HXe8yX3iNfByLpH0K06qDqOHDALzwpfBa3mSdhZmIkCINMvnzWRW8dw
	yIPNW4W6cdvQzrbFrEhtAuHaxhEoqy7JUdMKkb3Hoic67yUtpRFao90kQOcFic/DlvBr8A
	j5WP+ZpVxamU7H4+wNzvuvWmEYzrZKg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797532680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
	b=aSAUjB34tt8AO5SCp9KOwh/D+Wh11AuS/eCXpQe9DFJzdKhcjhx+qbIScdRzeTXDjxU4qI
	w0Bl2wFtXCP9WH5q0B/YGWrKwnkeL3sV4iaebFv155NU+ws+XGUuqhLnLQYXHsWA8CNzSm
	rTX89oKj8aMiIGiMEX/6XcqDh3VGp3U=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eXcDgYj6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jinjooo0321@gmail.com designates 74.125.224.54 as permitted sender) smtp.mailfrom=jinjooo0321@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680b0717916so1157585d50.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:38:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797532679; cv=none;
        d=google.com; s=arc-20260327;
        b=p9hA/wKAPhjyTfUHWdqrvRXAUlvFvKBqHdKJAGnDyuk+wiy7mVbVHtjLE2jjtjCUDD
         N2s5YpuoVT0mX78nPssnFB85wJAVFJBWLtAyXVJ/BZL2EW4nRUgZmkGjhEXPZBomNgL2
         td4uVLzJCKnQM75YA5KBLVe8L5viU6IKwOCwVCNVIghOGdmSXDo37nLKuZ+iKsTOLRSC
         kZonYdK5rbD0YoqtCPoePj6J5mE06T/NvNFFGjgi1MRsMNSBHNXr7ztxyL95Cbea999f
         2pxHjOQUPDI7Ucdu7i5A3ErInVn3xUnwPongDp1eAoE0P4yjmDeslGBX/UG5A6pCUq6u
         usaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
        fh=Y+IpK+BOkfnKCOX2fgLEGsBEQdqmVp2kmnCtNDNnBME=;
        b=o4dTijMl1O+r435FIrsS3aYUkaVYxlIV279Dt0AH+Nk1kZdqLhfiP7if1jLxxAjuJu
         oAebfGChHc0oVA31ZaHR31t7XRaV95lGovHcHLbBU00biOsliCYV24uKTbwuy0NTcbA2
         v/+oZGzXeG0tRBfzo61jS+tcw2z8dXUfZyjoCIVgkK6pp0ng6HWfRvRKAEan3JIAtEtu
         vwBrL/c+h+jcivrB9MNO44TDAkyMxyhmvLwQNf/L3o59O07f6J3KlQ9TCRw55vecfAjX
         OKrWRPYYAxT254MQBgUVP2Oh1XXs5Wa5SovksysLs49zgULato/YjRhlhgZFaxq2bw1P
         GZ+Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532679; x=1798137479; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
        b=eXcDgYj6MMB3BQFnOUJZmAkj1AtewPOScd68cXAZL1wN7irD3dZ2O9O/YYH68jV1Np
         CtsT1AvL+faSbyVQP7JVBibLPW/XJTV9fbYHcKxCRddgg5O8OcgLKAxLhGMrmRrJQqOv
         rtxAjJzeqTrBq5PRuktXewV2Yo4ZVBzV9BEDQ53aEQKlh/bxvhoa0e0vrBJmkDWHs62I
         LgfdJbSTlD+ef53PELUdPAKaGCyPVhLI68RpuZf59dyXx5S4jqJdZt9UXhj45abCCOXP
         06+UpzkdVluI4ctyiMzgxxxiDdd/JWZvD9A5DsVJnYB14jCawNQ4KVLJOcxRWHntX5Hd
         RvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532679; x=1798137479;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYnfb/HpyNbiZDaYbJBhOUMCsyz6xeYgTxp2Fb+HuCQ=;
        b=lKdeo9j9Ew+QvEu4L4FLuMRKogXe/bTpHkJVEpDEcn0PonylLOExvJvnuEOWKgL/oP
         hb5+AR4/pe/LKWExQFrpb0p7sGQxRDYC0Uno9I/tiN2b7RrzbAXev3DvB6ppmy1UbTko
         UI4kro8IVbn6otsT+v67iF2FOi0R4LCS3aYgsdCcIB7svt+AqBmKgx7K6x+WV5SA+2fA
         If8pfKI/5NKaSVlOZFF9wTITshiOfEbqJfuuXEY4SRP4H/qn0QSkuYFEWPGTcDIuvBSR
         NkLoyMzHX0qDc2nPmZ4cgZSUDgm/LB47g4J2jpt2tplNXzaggnsRQqAYh1bPYnZs6PaC
         KhCg==
X-Forwarded-Encrypted: i=1; AL+hErGaNo1NwnJT3Me1LUJqQVcJabGj1PnQqq2ZQmx6ynms3FTh7uVVvryZIQZsFs4IY1sii+uOQkXAJQ==@kvack.org
X-Gm-Message-State: AB4q+uGR0FGeahM2+o2q7Y8CJ6f5vQgcb+YZSnlh0pI1Q1ps/4UiAaxO
	RHqd7/YPgIY24DpTyhA23rbpH+d+k2ThsmHY3GWA0UeHfxcOy1mBCxaHKir2lmuSJ2CG+SkGWkk
	qNTlmPGaNf1zuiv1EJjDwwyRMlP8uXRs=
X-Gm-Gg: AZFdTZfQYTDh3dLdl3KGooSkfUrda/niIveXmFt/pnEqloqmGJ1lgXDqdLRoZ8ze+Fn
	dJgF/p2li8IbS2jsNyl18qg+pf2SZIDsoPK5QoVmr6JJs8fB8OHx7zS97jx8IDJHRLIxSip9ucj
	7jDtDEvhBraZoziBUlmwZqGdiJCY7qJ0/fNoJvE8PeOilWQKIzmSy5c+liTh91tzOa7zjigmRe6
	T4X9dzvpi1KveeViQ08S3Gl+/Z2lf/8p9sQg/kQn9WUlL0x95d8kKdrN8LFi08j+1uCuY9MrMYX
	Lg6+Mfkp2HKO6JYTRX19AevisH7sp/s6D9T6fxCEeLNnRQjDMSFSH94fS3gTJxQwwwUwuYd7Gtm
	v6VvfIAkGK3VvS3Pqhdjuc9E3EjJC0lCShrpCAQlNRnj/4YtXSF4i8ug=
X-Received: by 2002:a05:690e:488a:b0:67c:11e0:564d with SMTP id
 956f58d0204a3-680bd37b718mr599999d50.14.1797532679400; Thu, 17 Dec 2026
 10:37:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com> <20261217175353.3734845-11-arun.george@samsung.com>
In-Reply-To: <20261217175353.3734845-11-arun.george@samsung.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Fri, 18 Dec 2026 03:37:48 +0900
X-Gm-Features: Aa3M54oGtd_5obCcter0cQfGnaq7mHJdZt1r-3qjUL6td5Af-U0jqJ7HYQVpCIo
Message-ID: <CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 10/14] mm: write-fence anon demotion onto private nodes
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
	arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
	Vikash Kumar <vikash.k5@samsung.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: aw3ci5yahnenpigz8sth38nomgzddpu3
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 92E7A1A000C
X-HE-Tag: 1797532680-484224
X-HE-Meta: U2FsdGVkX1/vQN5aQSQC6ED/T0dSVKIF5q5gl/JZOFla5/v89rCSCLHam5NS0cK6SQ5Vj3f1uliOHXxf/5FP5ojwHsnks2c1ABfNJYWfil5IE9lCbS2RIqO0/waMp/mg0hABdQOBzeTZtlsytEgiGIYJ+ZjTNNSdZn2uaVz57/u9+foVhMZI98lLiRukjCl2TTNDyhbyP0Ctc3y/ZlEJMgC/mU7V6xR+R9oPTz/6k8hWjx3HvvdctjALLh4cup11YAqM8RDDEkOFmlNkRKqj3FT9CLtSN0bj30Qv5fM+nROhIOIaYVeJj7NOVuCbP9k2kr7U5E3xCqT0g0DWLEXkE43zZNRzGc0sR58d8tx8tTuqxcsd2UCWJMAxCGOAdPqX9xsg72OmDFI50cY8QiqEYFSdCng6b/rh2vGwP2J1trSgIJ8mfqPrfgMY+Bsn1p7OnbhbM+6loqaW20FphO8D5NuKxBBb9s4TVvixvnt+DccP/uP4vUcEVD4kgIFI0qhd0zsVwKeT90ES26oQXKPlxohOSeZE0ytMQ5CGxYmfsh7UlBBUHnBnT8WWmqBM/OlyCBjR24vsyslyPhceXgNGssvARAjfMT3onuWDqBRSzYHBB9aZ3UxutCRCvvlRzU935OSV4SJOZA/OUqDbU6JORaOw8vUdeMSdR/FjuqNK9+FqZbGFYOR9kMZH0Giqs2vHY8OcaZa4w/npLsiON/DlG4WnTwBt1RTbqRVUXaN1jQGAnj9h8WoxEIkfzIaOEPnCcZ03wTAEFFfY+ExgGwMNJz0xup9poI/gjy9ZrAp+WhXb859kswKux8BrpfGB8TMmVYA9mfFGIDrCm5A1n/W9mmg8uhv1xEFb+hjc6QkR/tG+ruSzOBCpfknARk/3w3YFRIejB51/WsPt8SmNKNtiYdhSaNpN8XwnAb8yP5I1Y6IGo1Bs4Es5eo9ohho3W0ozY8TQS4wpS9n6RRQUwf5
 DxIEQv5s
 3xpxbi8TGi6FTcEnrpB1hJ05WyBRxxc4uEhO6Wgy5tggiRPoF8HtiLXqBWUu7lsZrGJzSPKcDiA7mO6tT+uvCeEkU3Pa6ON7R8Jg/Lne/U0ZhQqVkpbg2TC3cCM7isNkkZvtkqgjYatbiQo3DutQnsenUjxyWv98R0N8Kl+ajydRPxZHHN+HBp04h34g4hlN8nE5ZNcFz0Uj5PdkPMMpXm0NhsU07wGQsUZs/7b0m8sISHtsDcYc0ENXBNCRWK+yay1HMrE9ccEFkfyyvh9JWoBi6vyZhE24q65eVnWyXbdPZn6pace7G/+U+xqG1jT003t4Tamt6UnmeFAN7VBK2aprJ56aKAum3peTkoreAhnTHkQpQ+yemt1YK5fYrCMFVqWkBzfHSQUEauyJgLGajIxFvVjYBgBSM3UMk484QBtxDyINjPbTeNJz4QjmW/8oOj4S20wRXYdGPDk3NvSiOIztCsbIkX8rNNwe598adbHW3ZHmvVUuWWGSjJJsl6p/ZAA1HqVVNEY0W+cUSKyhGXB4N1oJ14BZ3f8JqKJoKkIamxkJvidV+mYoxoBGg+GKS0/WAgPROCfpwouwFnRskP8f774k+g/lex/x+pNi3E3mDkvN7VtMO+reCfSOn+Rfbid3AMr4v2JogoPel/tOHNTUaw7ntBU3H54u3MY2p3GbBKwc6F4e2cHf6m7+4l65q9qNO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arun,

> +     if (!node_placement_check(folio_nid(newfolio), folio))
> +             return -EBUSY;

In __migrate_folio(), folio_mc_copy() is called before
__folio_migrate_mapping(), so we may end up copying a folio
only to reject it here.

Would it make sense to filter out folios that would be
rejected by node_placement_check() before calling
migrate_pages() in demote_folio_list_private() introduced
in patch 04/14, while retaining this check at migration
commit?

Thanks,
Jin Jo

