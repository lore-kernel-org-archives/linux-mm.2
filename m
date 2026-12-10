Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 455D0606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6Syw/Eh
Received: by kanga.kvack.org (Postfix)
	id A2C616B0659; Wed,  9 Dec 2026 22:05:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DDFD6B065B; Wed,  9 Dec 2026 22:05:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F2576B065C; Wed,  9 Dec 2026 22:05:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 39AC96B0659
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:05:31 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6177F12061A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:05:30 +0000 (UTC)
X-FDA: 85526582820.16.103C6B5
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf21.hostedemail.com (Postfix) with ESMTP id 906BC1C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:05:28 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="r6Syw/Eh";
	spf=pass (imf21.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796871928;
	b=WDDB6Oo9mBPYI4JIv2FBk2NRCtRREddmHOfw/6Jb7tylWBsjRBTBjwf4M33/9rc4hvF3bY
	VDAEQhr7QR/Xr695MU6eO3wlWU2gSNWkidwG0HFmx4q9eYBexYI1BstQSBfEPKMW0Cd+wv
	1zkw9099hYuop0UeWLupvP2aug381Hk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796871928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
	b=DNeIrWzYjTDP25h05bZeGyJhU+qsNru1ftOYd/kC7+RmB1EuFig8FVdgJBK4h0pVdhZzkk
	e8VPCoyelceSQkxfRYzWev2LUeqcS/Mrmrueq2dqCqWvrLe/MIbtxUOh+WRk3HUU2D/yjS
	zgEL2ucBI17HDf9Zn8vv8bUgMqx72oY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="r6Syw/Eh";
	spf=pass (imf21.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04e3bf46dso1800695ad.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871927; x=1797476727; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=r6Syw/EhoFi4avxFMb5Fy4GVBNKbWu+nBeVIRL2kiuiHsh01wiYDzSd5AJTO/nqutK
         fWTQs9Xxj8XlVEK0uCSp+doSYmuHnNEkfZT9apJAkhEpb73Hp4CKjLcz4DccYZPeh10L
         tbGwonwyJkdotP9gSi7XCQQsLzB2cyX7HUaLNFFthZV2E0ghIkLZkd8w4sMpcwgnG4Ru
         5UbcXfFuf9Gk077XPasw01EOIOfN+ydDyTJjl3z/HxbTC1y9BRydOo7I3Qdhvu0uL/6o
         2WChk8yQtq5tUOUzKH6ebCeRdvLvDMa44QS/PUvptKaGeDapq5VueOzwsShq28pl31wD
         HzXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871927; x=1797476727;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=PAyC+n+r3qwp3zRluveoi+y40ontRDrAvuY/YbTOgisd7m8PUdrJdFSl69UIKaUqOR
         nWlieI2CfkL6dE8i0UWju33aTE0cL6Mzt2T8i1rYHQtyKpAUhp/eCs5mhWZYCk8+x6gm
         ilRZh3af8sHJlA/4Xom98GJY8yMOskugDZ9TVZYolsrY5US5smikNwjGi3JTIaWfJ/sj
         AtHDBfSsazjz6vcCtO+7lpFRCGfkZspAbwqsV/tz8+y65RpEL+fxHQnA72eVUL/k0l+y
         91Dfx15xXRmWD5MO8SizX9g/tLiFLKjdnkur/FbSXugQfiubJHCjipiq25HnpfIohP3u
         gV3w==
X-Forwarded-Encrypted: i=1; AL+hErHrxVP09iK75WoAzT3aruu6W9yzH28yQfwcR575TwbE83DEkTl0/U9tlWrPakILRTARfPPdL/P+gQ==@kvack.org
X-Gm-Message-State: AB4q+uHUmKKmbHVlKRlDhjMHfIuQNh+H+51KWCyb/fmFZzEyb2H88e5u
	MY2618KW5F9gB+ka+o3O4gG1k12reyz58eiwl10v4cZ0O2aTwxAnALg/
X-Gm-Gg: AZFdTZeQ7KDvOuE5pOYxC6sFwpIAD70Laz8ZoCTyEWFcQemjdPBsS8FeeNrefDiuB1m
	j4uDU+4SsDddVQ4Ld/cKs3yJ7/TubE+iMRwfJT0+rYibQTDpd1DQtXn4xXLynLYcyyM08gd708Y
	kiGlghZHGFGFc+TEsOwKnTJ2MDE+ygZfK8P5XiWgneZlxwNH2SE8JS0qPslv52SNYQaqA9Ak6Mp
	9G6MB6s3gAH2B/57JDGngt8RtVxsTfXQSXhbkBig29RUk6L41aoh88IRBdIUqj4GTnWqclIH50+
	zZ4bj1Q8BaOhHY+AQ3A4lbTw9pyic2VO/RR+z1ehUf10GtoOL9oOP/q9CGNHVwqI0fzfEvJKDT8
	ypgALgTlVVeTUMXCuXoIMMXikgPsXTw6XN2cNSyZcsedeed89SFgIGy2IAPVhUqX5jpiT4Wc46/
	SMiE4DC9Ws7o5dnAAdYxnCSz1LKTzxisJdPZ9yaH7EGt2UW9HaUlSHyZOt7nL0o26xPE6KGaqEx
	3n6WMOOa2/xmoSc3aqiT2yR9/BXx0c45Hk4RUDY17yjOiDihb6UKQBvgMpShyx6Pwd2PgZ4MhJN
	WCz1OKfWHWFq9lpBHqVep561+ioGDIC15/y63BjYF+39MvWtby6Io8a8MrVumCIJQClBzIWOBgT
	vEQdwz6fsTSCsj4Co8AibQ+U4Je4wMc/3yg==
X-Received: by 2002:a17:903:190d:b0:2ed:ebc:460f with SMTP id d9443c01a7336-2f42c42ad0emr54399495ad.33.1796871927337;
        Wed, 09 Dec 2026 19:05:27 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm28371365ad.28.2026.12.09.19.05.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:05:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:05:26 +0000
Message-Id: <DNGPXR3AYFTK.2L9X9P3QCSQC7@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/7] bpf, fork: fix use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel"
 <riel@surriel.com>, <amd-gfx@lists.freedesktop.org>,
 <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <bsingharora@gmail.com>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <yonghong.song@linux.dev>,
 <martin.lau@linux.dev>, <song@kernel.org>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <jason.wessel@windriver.com>, <danielt@kernel.org>,
 <dianders@chromium.org>, <kgdb-bugreport@lists.sourceforge.net>,
 <sched-ext@lists.linux.dev>, <linux-mm@kvack.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 906BC1C0004
X-Rspam-User:
X-Stat-Signature: dqa4oo3okb1m3pbe695c6fdeffudg5mx
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796871928-55721
X-HE-Meta: U2FsdGVkX1/ODFw6lbu3WGJYxCiQtkRpV0YiPud2PFOjk8ZW2EB1OTfsXH9ayZHEn0M6zkcHE6M4FWv/wanOOqZW/qnjQfZXIY0BtDLY52x9Yzs1G1YP//f7fUotV0e45gIUMoJgU5Xa5O2UIBkIgKpPBhW8bPJZKdo2dJohTXTKSiVE9YCa2ZDBwoYnBbebpYE85snoJCug3kQlIbaRrNkwG+pt7As0epBWcXIIFFoajHUE9zNFwtJcGIoe28kDDVdCalejyilriEzFv7P25KXk/0ltF4e4EnQyjcP7XEyqW/trHjIhF/pk8WpHzws0nXMuRsqY4amadFcOJ2bncb59qrDqrUVgfyy1wZGvzXYmH369urejZeLH+UJkqNowxnPRV40MIaNmDgq2g6E8auio3aCgZ7Gbj5mecTx5GMLdKUHmEZGvH99IPDnoOX7oFCqP18sGYWRw/GlFd0cAOnPCY7kmH7X7gpPvZoiFd2hcAaIcuNONw6B9zlMH1orKhSf1Yf9msAzJe4Rl/6cS1DmCULkypaijoSm3fmUzpQ8M+9yuzqNLpnNnQrn3KbreRknlDyotZlXVCjgF1jUAKkXpI4Kvo2ZtcAJgjyVRFrWMg0k2aaFlFhAc0mCRaRf8FeJJciGNNqu9DK5SjBWq8ck8cTJwssUxv+Cqw34s1fSWxNCNVTX2okShmnvWMdyx4x54nYxa1dXs7KfPYTd712EjcOd9wEz5YnZKTpFfzCU8uJwMVIGH9EKZ4GYChfs1b5ZDTZNtLnF7kW80rxCWu6W56y+1Q2uqAxJJHRCZFCILYSZvxoE1MzYEyimskEFkj5Mwx6awuLE0z8v2bC8+jWuUEtFGDp1i4O5jUH6N3H9eQMhbmbjjrgNmOSQ359weslF/carIxGorPoj5n0Udmpvfu5kmMySeT/atxyg4N5G8TNhcijWaFQ+V5KGn8LP+udnib+FgLVR3dMJE3GH
 BYkVnnw4
 70u2MEm8EwTylljr1E1SaWrpsIUxNS0+cmOSLxHaDeYQ4Ld07kT4PpIiylbRl4jhTlsDiwZKXU6tT49lRwjVFaHsNDPw4JoJ70NRGsrEe94OlUKON9QvLuE/8rOnGg1XA2kt4rDNRfOASSySxVzHZGA/RMq1J1KT3ImVhyYlfT1DkN8C2DN8yzNQAPNsUO5Zv7QaJzx4QTYhth2uQY2EefI+vzrKUV2T1NZFOtq5P9Vj/9FvQLuo3QV2UoXqJHgWRWeyMWnWnVCLTPPY24FKhs853vITFqnqnveE4xQeGkiSb8dopBJJvPXo9YSmxrQm7AyJmhTZEXiYa5RFBheF24Xif/plIlElZsOHlrelE0neS1iHc21i7AAl1LOCfzevxYlIw/ljE3UnX8rR6MMqFPtmnIBX6nKZbOpq7ei1hb2POL/XRPKsmV6+8You7Osu4Y4aPox8+p7xp9jnaZ/4mE+dfssYgoGs+ZGHMo0HMCs9ae6b+v6Pb9zIB4NQ7oKVDoPpeahSOKMzvmjenJN+Lg3Nu6bxPK+l41rvn0njZXsmurTW3Zd/KlN9eMUjBaPz6GoEd7y9gMmPaW3DCGSKKNFmPX4lXPf6z9nD0i1DPxBbWISYL4q+q3bAbWVZWsTbqSvdkuvVGpEPkAc5ZGbpRH6A3iOwEfyu1hH0PasoPUf7O+i+DO3qKzD0q1YcaFAFfiQrJYGtf8nSOoaoLH483Ht8rQazlVUsV0aMn0+eogMrMdx2TX7LXD+7kGPo/lULNayWYCBSCgtNKbWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 01:27 PM Chris Mason <mason@kernel.org> wrote:
> - Patch 1: BPF thread walks.
> - Patch 2: idle tasks, which never get a new parent.
> - Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
> - Patch 6: bpf_task_real_parent().  For idle tasks, it needs patch 2.
> - Patch 7: a selftest for patch 6.

Applied patches 1, 6 and 7 to bpf-next.
No idea who can land the rest.


