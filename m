Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB2D8606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 18:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FU9rPPI6
Received: by kanga.kvack.org (Postfix)
	id C2D9C6B00EF; Sat, 12 Dec 2026 13:59:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDDD26B05B1; Sat, 12 Dec 2026 13:59:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF2E06B05B2; Sat, 12 Dec 2026 13:59:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 85B376B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:59:45 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 32EA3C0CE4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:59:44 +0000 (UTC)
X-FDA: 85536245088.11.7FAFADF
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	by imf24.hostedemail.com (Postfix) with ESMTP id 5B695180012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:59:42 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FU9rPPI6;
	spf=pass (imf24.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.47 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797101982;
	b=bhjM558VWf37gkPdvguEd7skOrumWd5pWw6/OhEuejNjiPFk0MzMXp2uJqiLnUeQWP1wq+
	KrU3GyGETog71+oQqZDsC3CX7MDwz8nMLtzzsOGrz6ozTdsxv5NTzsa7VZ3p7oINqtY3Jr
	GI4s2QkgwxeE9ZqQxwcojSZBdHnbTiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797101982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=chv6e3KRhYKHP4DZb7kxdsEASy4Cp7HH7OGYb1IqRU0=;
	b=5Q0otuQEGK7N2MbK6zIhR53xBYGrm//l8l0PXusfiAH+5Ijp+8wnJiyCTfHkj9Zc1lfZh4
	l4xZkQht+fzSGtPY5kRRQzJtVzIE/KJGmn4npZZ6b0mhxJjvnzY/XQ2b2uErw4r8OesQK9
	3EopMY6ZrAvn4ueesuf8lwqHnZ6Wd28=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FU9rPPI6;
	spf=pass (imf24.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.216.47 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1317536a91.2
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101981; x=1797706781; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chv6e3KRhYKHP4DZb7kxdsEASy4Cp7HH7OGYb1IqRU0=;
        b=FU9rPPI61UDaoNuPCb14fMcwuZwylQmjvXNNVU3XCoHQJyGMJcdw2x54ii3ack6KrW
         5BcEjK3vOO+wpv3Q/NqmDfcNXUuUZLeSrH8HVWOUzGLibLMKtmTtBgHoZ2BqhH892G9V
         4P22Qjqhx5dy2WvJR6wwFiDfs8BCZi5sAXD0N0FErBGSrvgPqAneEQkjArQcd0egvCU1
         CLjBk8UyJAwnlHsnMWCowk2pZrglO7yxV3Opwxk8suBlO/bFBE+5aqIsStA3xo/GjrJG
         8ElURqNQcKdt8mb49vzPnWH5CZTnrwYbrQVSsbb3Ct61R8cuSdHubiQktq/6I26TKXjC
         iYCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101981; x=1797706781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=chv6e3KRhYKHP4DZb7kxdsEASy4Cp7HH7OGYb1IqRU0=;
        b=2bWayetLtntSwjugHyZjIu8erNB7fSv7pkPMKxk+oRQ7SSUYYWTyxSM+c/0BtTiypL
         rUVc1641HgbSEvm/CAdgvy8iMqnUlJekNcTHftwNY1tMFkmDnSq1yt0n5GIPHfNhwKqq
         5/6ipE3fma81DLqIMJhp0Xcjb19ffrBrS/hn3ysF3F33hzefZVVk0+nAHo5im3zDG7Ez
         t5L3+OCnP4zCtUhwdSO3Cx8+e4JvnC+hOYxps5v288nLQdWyYg4or1rh2sJax+d1f3XN
         IQp4GyoerkL7UMe9PmL3rMRGV5H9hKo8mPGpaPM2vJUBgDX+j3cfqJOxXbS0HgLPS9vg
         BlrQ==
X-Forwarded-Encrypted: i=1; AL+hErGNxI27X9zRyQtcoXD+SeV3TbqoN6tjtyHrx3xtjPOBuCr+Bgc6VNc9tAkw2crWcwxqZkQWmCuBDg==@kvack.org
X-Gm-Message-State: AB4q+uHWGER3RrQvFxXe9IehHrITv2VWeLJrMgnMm82qY44uOyRjx7bC
	s/CzFLrUuQ9bDkq6SKzG5J+9NxeDVXOsFuRdG3VZtxSdxF6o35Y9/XtJ
X-Gm-Gg: AZFdTZeh8W1gLYGP+lGq468hhxiCbzfdFGUXWLfdggiuAvGllbSUIrDHLXGFMASpoPr
	1ktC/EcRV6Ikiou0wiEymhXaISF/aM5sOvYQ3LhCxCI79zHWsL121wDort2DHYXxapEtivamIfX
	MoD3uORDYDx1hVyX7OxvYTTZ3SkwSU6eDXYgen+a+uP01vRQiRqNctNqvcrC03q5uHNVEd7FOaT
	guB0UDbFDRwM5aepffdeRXdU8O4YCrpcuzk3z6mn+BvPAwgNQwwmexlP71cyG2/DwEx/ZAbzem0
	lCCJt9AzfekS7Z/RkEEOWqv8DcXYLurz/WY/5Z5NFLO+IVccYrvoa7G9TVmA7PgOvykj50kz+d0
	VBSGpBtVNU/5hOaIyoJlhufKGOwRkXJqpnPSlSniqowyrKR9/VImXDODuL7woJV7S7QxVjkZ06V
	QIQ3AgG+ZmLcyPrjGHESpwteO0VSQ7aiHCB4QGmTzUjHtA56wzpzIZ28ViXu+E99rX06cX2Qvy1
	pgLQYPbAXg/c2paz4y+f/JqSNVegr108rOv72SiLD066b3eCYb2cFBNDw8u4vPesYG7RikRcv40
	EPWH8faNvvBAkbnv0YXojIfS3uV7CnfSKeqwvdZOQ2OBv9I30kQ=
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr1879551a91.23.1797101981142;
        Sat, 12 Dec 2026 10:59:41 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm5399027a91.3.2026.12.12.10.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:59:40 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	liam@infradead.org,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
Date: Sun, 13 Dec 2026 02:59:33 +0800
Message-ID: <20261212185934.4042112-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5B695180012
X-Rspam-User:
X-Stat-Signature: 7m68fhrd1wjdefeaxz7qccibmharp1tt
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797101982-559868
X-HE-Meta: U2FsdGVkX1+t7z/Usq0VEBzKqt8QTujHfEwGtPZq9Q3f3JAf7m4kKnZFhklzPnkvAJTkVIJbBOAaWGw1J0FoECjBu8P5fEl1GHWikbyzRmaNAspvasLvNCfzsTNw/fFJZW71BGvWRS36Egy08cQM4U917/byeLUsLX5/3lo0+kmqrVb5/OIRPFaqA52EO5N1ngZYzvxFTAvKmnN8+VCgfG4kwBkXHmq6NYELdHtqoCZrzYIviusUqZQa2In6WCtNpjQCECzqWQPK7IopNskg2u5HhjBLqYxwf+KdiqAs17R1QYhMCvcNhjJlm8QC5N2nmIxOzqAl0nJsn9wbPVM+skxZroliQkYOMvED8LR5MaqHPnEVbiep1W2HYXBefunbx9r6RyafkrjSaO61OAWJmOREve7oRGLSL9SJOtYJpUIxmAfLftLKMfo9tolv4W220wt8rY6qQ3inZo1oQJwpUaD85oqHLSCaQ/6fa0dGZEY3pwL9002WNx7bX35ySvWg6aAPHArGc/N9Zo2Vv75h0sdqP+3jyNBusYEdD/zEX3DygsWhl0HbP2T16wSwy4ZT356NsBOTnRh1Qitflxlo288x08ohUkpRtLGMLYjCyAbZnllYzoAW41HXIwYUNOIFPVT0nnZZgP/cpEyHtjBelYtcXqlbonIA6aBk6FAdooN8q7slS4W2wzVZaTu5pxnidD2zq3LwbSthbGHaS9OFQgaps6bblqZnZ2EKQtX9L5P/ty5GurNXyJ815RhaANhJMkykcZ9V7sIZPqsFPFN5AmY1hEFl5CgWtBTfLBx447WnIQe8pyKHFfTjCYbBSM50ku3uO0lJ3f0XwQfQytyQLq3fRJQMcws/jNffP5JSoZB0WMZQzQRi4VNv2CrJap7myKag74WxoO6F6eU8JjYbcluhoWuLbeeMh+vtHeZBgjLcU+DWNuSxP+Z/XcEtWSLcPe6PaJjUsB7tep6ACSP
 gFC4CZiv
 j2/vdaM1jjeANOe1orQqECme2pIGScErD+Vu2gOwPG0YFzaNgl208fqRLJxO+uVKtCVUP2Dh+cwiz6FIkC8snOwD61qDUfpwWVpsQK/ReKgYsHlETHiSkK/yVk9E1sXLUOnYNUTLder8PzaSFepuP57v782hvxylhc+sq/vDm7PRE8Ql+UYdXKTQOyghtX/iSppR/NdaFX0F51j3/DV2YACaj+AcmexqG4oeZWq/7qKZTb6VcONFnZ7Zd547AuvriqhGKL18zAIcu6S8696m/j/x4QjXJpGqPbFsylOv9Mwm51M4B37K6ywLo5zPH+X1KFSZH8zFtSd3OcIzwu7svstJrrzzromR1tdajpsgG4vedD0NFhBWu53gWE3TeAd5bqqy+TStvLdlox8zxBWGBLksvwVojBlIU1udA0jg4/2/15oDarJWLyliw3DBb0sbW34AFpRqqH2Kp7vT0z7uc0nJyvXc0pj09R/rlrfsvkat7UeZGwE6XPdP0XPe0TB3sbLSwZ/PD67I/6PnYFcLKEyOBLTzAtpFUbYYmm3WY8gN/wPvvumDtcQsZJU4c3LiYnqUqvHq3xZ4ZzMUfbTtODdq37hbzRpm8gg5UyoZ91gor8z+tTNOqXf1QMu19dKzkTzq1n9F9GhW/AIQMROLJhHUqckZPEZoZDePSuyL3sEbyosI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 05:39:52PM +0000, Guilherme Pinto Barros wrote:
> charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
> hugetlbfs on /mnt/huge, which they create first. When / is read-only,
> as in a virtme-ng guest, mkdir fails and the tests fail:

Tested both scripts in a virtme-ng guest on mm-new (1bfff9916632e),
with cgroup v1 and v2, with and without the patch:

  /mnt                  without the patch   with it
  read-only rootfs      fail (mkdir)        pass
  tmpfs on /mnt         pass                pass

The sashiko /tmp comment is real: with fs.protected_symlinks=0, the
kernel default, an unprivileged process that puts a symlink at the
mktemp name after the mid-run rmdir makes both scripts delete the
contents of the symlink's target. Keeping the directory until
exit_cleanup(), as sashiko suggests, avoided it in my runs.

Not tested: page sizes other than 2M, and bare metal.

I tested this with the help of an AI coding assistant.

Tested-by: Kurt Lin <lylin1023@gmail.com>

