Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FEF7606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRTQ4jUM
Received: by kanga.kvack.org (Postfix)
	id 965B66B05B9; Sun, 13 Dec 2026 20:16:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 90F276B05BA; Sun, 13 Dec 2026 20:16:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8250C6B05BB; Sun, 13 Dec 2026 20:16:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E95316B05B9
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:58 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 190051A022D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:58 +0000 (UTC)
X-FDA: 85540824516.29.65C7F25
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 519B41C0014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:56 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KRTQ4jUM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211016;
	b=A5+FBF4Bgcp3KYH0zmlebT8sUYZ2JLmeTn9ZtSEI7tJn7+L/5itomI6qDWI5Hu9NC9bnUI
	RGhm6apaLerv6vVuklPhBYuxHRts+yucr5P9lUKZQxXaGOIX+joq0VV/VsvCwyFPDjywdT
	/2ovsNT8DusU4PZ84JJizaCFAYplKZo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wqSs/JLysSJsPX58SPOV5cCqFrjBiprva/V4NjFvLbg=;
	b=prN7kPG2KAcLgjEAswpR/Pa1gJStGpb8yQV+WoC/C/o7qvNMsGmFPD5If2exkCdpNS8Dr5
	m4c+d5tJ9pbzns+4M2quoLm+1O6DtOI/ueSGa2orLnWyKenocYTWliQqSi4IyM1UvaJsAO
	kSGz9j5gSgN4pSXVyjm+X8/Y96SoC58=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KRTQ4jUM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 995B543DF1;
	Mon, 14 Dec 2026 01:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B3D1F01567;
	Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211015;
	bh=wqSs/JLysSJsPX58SPOV5cCqFrjBiprva/V4NjFvLbg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KRTQ4jUMi/hLWhIJRmf6jLyGKUScV/pFUAacIWtSyUM3gW3yqAQmH2J2jMpIJnRCq
	 US+vgI86+WpH2A2UolYy2pU5xz3WnLkoF+qNQl6yAbvYkiD0WViDk2r/Uc3pzJ2gTd
	 WZQ/MetDwubHzNcUmLwMywE9Gfa8MDiy2ppIusJ6Wp2KwLIdPD/vwAk3KeT6k6YoXE
	 gbkVvrLCmXBW0RGQHq4mnsMURSYouSyXaqSwzdZpu9Sahxfj6yPbPwkkmGynhNtoIP
	 BuztAuP/42/DSMBY7BltWO3tOEYglS8BU9r9gQsVQGwDz6v0zx1kqMStaEJGNwwDL5
	 RZUQI11fJxWWw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 17/18] selftests/liveupdate: Test retrieving tmpfs
 files preserved read-only
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-18-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-18-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099447.2127881.794140607603278361.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=645; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=E4KsfFVIC3QsnhssDe1yNuNnfP9C4TLBRajU/vWF+Gc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N3tZLX0MNT3Rr+/r9vIJCxwGJO7H5WsolUU
 W5uG0bVUKWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdwAKCRC7dyhM23N6
 3gJeD/9x1lCfU7AS72zpqCqKqqTnVcAtVyaNA1pjZ+kCNlccB3ZKh8etgkii1HLfVSE+ninuCkC
 UPtjeR1sNwMBwSBJ4HXzy3D0Xvpkqc2LqfVjocyjNVIFpOKQWD/vSQczODYWQjlnTKVS076/jij
 YJuZp8U8mBzGluXxzixN7FXnpfAVI5kHIWNZZh0gmV/AbFonTCYg8m10nzct8G47bACItGpGlMu
 86iua7xxbNHjTqJxZsP0Bjx9wKCUTvZpDizjeC977eXpPRBMor80edm3HlhEc0LhqzS1ZuLiX4M
 xXoi4sYyoDxz19ND7ZaB942UAYOC49kxgy7nzD7IlflADj0ANzngPtWurWVX0t9bzob2PoLBgcH
 FC/kaN9YJwgELkvEbTIvLHVojpK8pruDREiZ1rL0KpQn3VgLS5Fid1Z1cNPKPX7benfFQnVZelh
 zMC6RUc5Hespl00DfrA0K75YGkxn38FcjyiZXccMQ/8mCYL0lAJEzw7id3tZhm7jmVAtD7s55dy
 WrKMDosqst8yg6c73DWmw0lSYzEuaYk8nhcC+t/YSHpMRZZBeGZjYt4ZYKR5JmvNtSeTKMQK6Fv
 gedueHTH5IVSnnmFfDAmg8p9zWm3ZFjV3OBDJezSFpiMlEEIuw/E8Tykn0UYn5jf/9YI3hWUlm4
 fozgZye5fZjCZiw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: uzut4d96z1mpo13s6dqat8pyscrnzxa1
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 519B41C0014
X-HE-Tag: 1797211016-30851
X-HE-Meta: U2FsdGVkX1+q8J1fRotCXNsrxKm2PxizCRyXbopwnmjdu2F9cD/vT6P0z5j6M86uD0hra/jAhbIdw5GITV5Bme4WlNgezBZsfzgWEy8A3cX7H9MiuMGrZSkf7aF1NXHBbUt3lD2YwunH4pobs5PvPZ76SJFEtdc+Exl5yy69tRt5FeI4SLr8OhBg42JWk3E4kr0vLOQbcobP378pvanes7p8YqERkeSCP/BDOASlJzbnci5fpcnwsZN4ZRNyq60TopQzz7T8nyDD2EPrt4TLgQFHy9ujk5kSpr3RPPV9aS/xcnhKChubBw9JsX7Ko8t2dels8Oe0BIofcJz/YC2hJynqGgDVNn9SHAJuj2+YlGEd5XsoI4REsV7lE9WfwmtgC0WqJyyj6BKwukMGQoVLyHP5tOK5j0DhPbesWeOPUcScLIuLTg2Z2xC9IJui3w7Bb7LJDiQq5t1tbyqxvbi6NdVAU/iJ1iff2GQEq4m4JthIQ01kWNSgCG/zBpd3up+3qe+2HpbG5n05BT2rvS+KJqjsIaJ3LDzS7Ovmr+feNyY9oxrhH2hZgxKnrT4Do69djkzLKRoT3wS5cjagmZlEMEBfflF0t3CSBrMus5ICQaN2nETYL6xe5u3awMMLsXoP/udFx2Go2NO4xcM7ujQwC2Didowmy5eWfqdSzh2DXcsoAmL5MA4OVbvTPvBn8WFBCY/kMiSYPQBq+1dRnOLT868lPg4HAIJiNwmKVE5DsjxiRuFIll3ypKtCWYZQYhXu0lyH3Yq1+oqEW5M9pFRSIpefumqfW0f3XTBSliF2U67JdR9bg9qi2UwRXzTm5N3FIpy3pojn8pvd/QLtP1OnqSq1sOSiAMpelLy3REjalJlav1e8SqiWUnl6PnWf1p/kqnK4kfcvkhU7mQjC586SkeyIuRVXVMohy5MpYOSgE2dLNjpg+C5ubeHrJtl0GWP858e6lK3RWRrQXD159Yc
 gtzW5NWc
 Q7f3d/B/p4B6E4FIjgdpExGhuyn1RvdOK1FUVDVomdv6ljl8iswsJ9Q4WtIl4E44J7D7BEJDpPIJw79B6Aeg+I7fgj+ojlR6l1TV+h6Xv0ENjE5v3Zp9kA9b3Vn1Tz29UB86jhmbiaqbV74e+77xs0B/IQ0BzJ1q5J4k/F953oPGXzzJvWPlOUuebzdcFxu0AZl3ksAtvbakcaYOJXLDccv6QKT6twoNJMnbOruUX1vvrhzceTSYU600hqcc04DQ/e3Fq8Lr9Nmls+kbLe7G3lFXDqXPygBAtA7uq8jVgy6tspDchXPr6P62Wr1ajJr/ewJe7nRoAOVwHQ3YfclRgOqkbbwVMdNuIlVqssVPQ+8RIusKXUfZBHcMKWDOGeIMHfuPrclT7mFXcO6OsJAnK1WW61NGP5/zb4MFky9PdF3ZJFQSbauTSnsWoEpP7pnfQ7iyhK9JHmSPYWqHHDkt4BlQ7EHWJUr4KgOtZFHmOlRpTY/U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:22 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs for source files preserved through a
> read-only fd, through a read-only mount, on a read-only superblock, and
> immutable files. Each of these cases except the first also preserves a
> sparse file, whose holes are filled when it is preserved. Check that
> the files are retrieved with their contents. Also check that the size of
> a preserved file is frozen, even when the file is opened by its path,
> and that writes within the file are preserved.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


