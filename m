Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1977606A334
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=mA7+Wmdx
Received: by kanga.kvack.org (Postfix)
	id E1E8D6B05B4; Sun,  6 Dec 2026 10:40:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCF296B05B5; Sun,  6 Dec 2026 10:40:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBE296B05B6; Sun,  6 Dec 2026 10:40:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AB88F6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:40:08 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3DA52C07BE
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:40:08 +0000 (UTC)
X-FDA: 85513969296.21.83695F9
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	by imf27.hostedemail.com (Postfix) with ESMTP id DEF2040009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:40:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=mA7+Wmdx;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf27.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.224.51 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796571606;
	b=2UdA4oimijqz/WvsLzXGVbQ74H115fxS3tLeDLrp582BF2ZTNLHe5VLRlLX5hq+HYo6ZUi
	9VubsBTwA++0hlKqzMkExBOM2xkngrwhktCqx16avW6LGO8YoDy7s7igSaNmcwU/Z/PuBl
	8ieDTvc0f6FBiWO56PTKzBmNeHuHR8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796571606;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
	b=v2UUCpDfuTST2SMTbvqRK5R3+sUSLNh+2mVHJBPUbAM/RjJ9nRlC0LR7rFNSQU/2JQNSq0
	4d67+gchCBDHm4s/kRpSSVdaViGTKLma9rxwsssvYDCkLEUmrFXgsFPpf3ByqIc5MWP4Ja
	Q8XNymzF87vl8Icg9hJBck3t4safZL0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=mA7+Wmdx;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf27.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.224.51 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db23d8892so2328896d50.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571605; x=1797176405; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
        b=mA7+Wmdx6qzfML03HfMiwfo0YfG0u/xxSXTmEqNMv0BNbLlyzCAK+Gp9rDb0PaLF/c
         xqbj7r8k+whvghtTieFKEDH7mAy5i+ZAhRG/6bVeLn6DsIPNu7UPv3c6MwNb89TmkBFd
         KgVPktJ6kN1WVy+yZUOnLfnTJKTE1NuENz17+ATcIyL4q41aLpeQY1fOV0Sxc1UjOM2j
         dLqIMV/Qzb7NQHc/6a1mT4sbiQriWWYnt0eFoJ9sQr65LMaLlBcnrdFoO3v3QKpB/JUl
         5WxWlssBk32TiPCh4oemr8LmIfbxaYQsLnHcEzlnHQF3IKqMbY5mRs3MY1NGvLzeAb7a
         MeCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571605; x=1797176405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
        b=Lp4lnCI3YL+nVDLceXIuDt38OOt24OIWOSmxxdAePfqa0Q8/7oJsaf7WfBm3ow84NZ
         8N5lHCl1Rf9myKD8Gz0XfRDAIH/Y/W25bNt0r67cnp53+Qv+68mb1ulR01p2HxTZ2csy
         oGXqXa0a+Fdjd0wkL6S1iy1OuaPSC52L8NUeb/zuOdCNb8v3ttj4Aly7BV3Z14EfTSKc
         SMESM7VcVovdlihcXxBJqCzu8fX/IEuyv+J6ztV2fAZ6lF8ku3gAiVZKmnOb4ZeFJeNi
         DgHENxj2kUPxi2HF/qvnMFAk4/6sf5+jHG8ficdwLp2wMs1HrFlAFt4iPMc4RvhPvI8K
         h/3w==
X-Forwarded-Encrypted: i=1; AL+hErH9xtafCNvlVHDNHRqp5rdr0JHhBljDsscWcmcyObM+2hoWAHfbON20o5mtkDoBIHjo8Q99FK6a4w==@kvack.org
X-Gm-Message-State: AB4q+uHOY/Gp60pAWQjuhDNMmGBwv3F6m6NgpuKJH/I90RvUvPh1omTn
	/UQ97GARo9IIzmxfm117EkXCTO8IHc7MZPsPO4qzLYLbqcBswl8YMT12FbjYcEQoLaU=
X-Gm-Gg: AZFdTZekaQT+djLGmj1WPa3iNLSAy6oL/jYkAeXVnlEyNzyqx1AZxHxuAZOV7IUxDgv
	24Za+YQpRGP14Xbi7WOGv2JyHgpP7lE79iNuv3VSuaXWsje+t1tAhFjWKVoHKKAWXSiUdooAYnL
	F4/HkjHbnoQLUCkXLa3R07vXl1S9YovWm/Sqf3g3LJJM+fqERu3+8dryb/UCKyLW0bHC5qzd/XX
	E6KadTvqlUz1uba1Biwl6S1HUyEFRxIqMx3FFss40y7UDdenDu7vKQRAQjnxjZOFzzMSxv+7PIA
	Fm0f+NwCV0qYkWBoRpBBMdq33odIwlU4K3hnTIKs4SdUFMjsnTRnSxUAB4He/uhjEJKGp7lSVh2
	NEzCcove8Ehvkvveum7hKpIgeUtzwStSR+ZXiq9YHNXhkC0M6kl6ieo9+XOpGn1e0hLvo86uNUZ
	0i/9CH83Sf2/8+QutoX17qTh6qhEUqgnaBPe64S9wOUgy5zOVVOYl9s5sdbAfSc2jc2RbfC6NWl
	Ow5HpT9ng14hJkmFk4dYuMyuYefgt5q6tZxW3zo8Zn3h1K0Eh+eO1P0z21UBwjvTtOIwrlwT49D
	30Oe/mzMr92lHiPpVLMhUiuSGQ==
X-Received: by 2002:a05:690e:144c:b0:67d:c1b2:3e3b with SMTP id 956f58d0204a3-67f6a3c2ebbmr5609876d50.1.1796571604805;
        Sun, 06 Dec 2026 07:40:04 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm3584794d50.8.2026.12.06.07.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:40:04 -0800 (PST)
Date: Sun, 6 Dec 2026 10:40:03 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
Message-ID: <axWB03jppnIXlr1F@cmpxchg.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DEF2040009
X-Stat-Signature: acp7fbs3f487fng4dj463dasypju9de5
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796571605-507192
X-HE-Meta: U2FsdGVkX1/A2qjdDxJJe3qxXK4Qqu2dgwxeZYUcyrxm3avMdN3VQ1vrboxGf14tD2bZtQwHAoqP1LqX4+IGvET6JiI7SwnIU2YJ6YH31LODxHoYw+PtkFSPp1dV3g7gvj+AzSWRr3DJF7L9PTy+pgdW0MOYVHju9ONm3aRf7B/FH3ILhw2hvDujmF3GtUXHtIYZV/35X4LYsQvM7K8Xba7vvDhxjKOOvtX2o02BhrNN7dxL6L0s48tjGAWISJEcGRVPxjnV8SSp0V+4Qf8mrK5JiYDsM8HyIlaDmguRIvNzbcrQ3LdwpIlOpqpKkA1ZuxMXp+lVEvVrZrb5T0bYt0uIwsVGpp/PCiBgl7lIYlt3n2dD5SsAzyEnqPBrSGyTQWREBLr+MZ2JwpKmTGbwxEaCHJTBVGm8oVNk6Hwz9eDVOgoRJF8Ry3UkY5zbzSQO1G1rJc3GYExe4TS0YZ6joBR9I+cSnsOkO23snphA/bSAFgeY3IeyuF56b3U6IocqEDaTfHM0sPX4FIHWnoPSkDhrgj/kLKRzkJjmvG7m7O5iJf3cnb5UtgCt1DXU2Q9xpW016Y0V/UjujtClAs8X5ZQxQgnchn1Fj4edvDnqiCOSnnP+BliC0ghufpglSF/sIi5jMF/zMXUDYt0KhEK9baE9QfV9pVSjEP4njh8a3aXArPcPJ8t7F7g3I9LMhHaqroneU03s8om+RctGM0FnoLXl7Ofxpz28qAP4E+4iV+HJdvb+r0XQpOBOZYEjSGi9pezXWC0MqIeeIbfXIh9QxwoOq7+L7qhos6QaqWQIqjR/RVin+hNuoj65ou7SqZUfN7WIsC8AI+fx3e7nIM5WNfp5HfnN2T5gYexNYOSFAr6HcwqrvEQOmbI9YaIrbyvYeN2/dfWstVUYeD1ksmUdAYzOwCbJSW6o/bOk5lTLNIv81YKELiWBp4rjo6s2TVZItOd15XlwOMDypAdLGvj
 U1shgnqO
 P+qu4cCYBBCM5UmM2wrR2E9gvKuE/Zo4rStAMZeYMPtu2Uk3J/znkQY86GeuYk7xWT4buDGbHADyd30EcXGxm76spUAEAdqVPbcXJ17ek/5WYU07XKbgDeLQt5Kk6cujeSZvpuD+dNYA9rzn5f9nb3OctHQPUHrXoB0Gu6zXkT5pfXNq6StKq4809E/jlTjRmlMIpiDUk9n5xu6uj5lOvzD11t7DjMLLxyyYfmyIUqnTvNqHJoOIKTmt8DDxx5bKZ5U45VwXaxj/R+iQYzTGPSHjJmAiMQQjYRekG8n77nxPTkvjTwNm/igbZc9vcppI8DixvG5vOW0YabOmc3DkquRX1MRE9E1eDtKzf5Ndu8VBbeBGiXNg62LXzW6nGR6IZyyjwU8oiC6JGpK1ePkHMH/iTgL5Xsp8jD4NHt75SP9t38J8ET17LhsHmJYLvk8BmBLkFa6K9S4Zvfq908dIQ8mpDevkRqCrkbaRABv24AbQ5UzDuxQwCHE1tI5R8Pvt1k1Nao7Rt4shh3BYo9/JVc0LcXVNcDJD5UAyZZ59bHxRQNZKCDfhpEvfjCGnGuNZWZCt1wug9/PfC3WV8K1dsh9romY8bW8ks/NyWYPNRP/jqCKlHyw7B6L4ZFHxnt1jb3D9TQhZtCeTQCfawf2X+AiAHgDkRPXP17thRj1vv1yzCJi2gdK1f0o/9bfrCwwdICKf6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:04:18PM +0000, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

\o/

Acked-by: Johannes Weiner <hannes@cmpxchg.org>

