Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C7C660A6F52
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKb6Xj6W
Received: by kanga.kvack.org (Postfix)
	id 7B1786B05B5; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 788146B05B4; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69E1E6B05B7; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0C2356B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:53 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0C5904021B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:51 +0000 (UTC)
X-FDA: 85540824222.22.154C250
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 40A21140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:49 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TKb6Xj6W;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211009;
	b=Kkkyhug7T2jR3I8zMg6X/xnPcFiIMDOfNEMDks2wBAzALzPJrCfwiqUWI0KpxF2MYIyEgr
	jtsEMWIrOeTnTrCmfwmn9tO7Gmr8U2d+akn/w2jP9bCxE4TiBNysqreW7NI8OF5610Yt9J
	FVLP0PLF9fVb1P4W9KnePjPxZT1Cnp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0+PZoYCAAMlV8IwjQF8wFYI5MKF/H727lE1uUK9oXWs=;
	b=fBBrlCnu1Glw9R3gON53ijxu1VAoPleiLVLR4QmE+/r5Z9B3vx4ble/LZoig/au2fWHVDV
	Hux0ClSix3IbkreVK9iwawbH8S5LGrFvhbJJpbwvg+EzZfA/UDXh1T4I+gEmtQhylKS1aU
	kN/B14KkZiUpDuTTN7hO9rZSpf/Wsf8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TKb6Xj6W;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36D7744886;
	Mon, 14 Dec 2026 01:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C23D1F0156D;
	Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211008;
	bh=0+PZoYCAAMlV8IwjQF8wFYI5MKF/H727lE1uUK9oXWs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TKb6Xj6WS11bFuqObGoxyKz1rshg/DEmqfMPgHZfHdbwnsbU6q+1Hjz2TRmD9AI0C
	 XFk8z9yJz245iA1o9iOHhxg5Z9/A3lpulTLITjDzymSYeJ6iU1tqkpX52/XQBFADvZ
	 Fg/JyKUCqGK+nJn21odmhYUKh1uMTgnoCVgM5ve75HW/GU45duL9JNwXAFKTp4+R53
	 2PUj2Fz4/uRojlyvHoI3f0kXtOMytKPmYOXWg6Sz94VfXl3tZ/j1ZJoTpEq49zeXWl
	 ExFvWLqpE4hExVyO7/dvReqL7qDlhKaXNV8GYnxlpMiG7lv94rotSq95Cqtvvu90KR
	 jqwTd9Pok5TOg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 13/18] selftests/liveupdate: Test which tmpfs files
 can be preserved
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
In-Reply-To: <20261123233924.3970932-14-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-14-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099444.2127881.15814238055796055059.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=721; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hW7VJKW4HnLFl8Fb5Hb7UjthweZRcM0BA/2x4IxmSfQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1174ub5BrjZfuA+RqPtc1Du0mqPKw9qZFS
 LyulJdVYrCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3sIBD/42F0dorX7ZOzwXB3uQi32rbh6xYerWK6iSD8QOml/kPjPSBwFWSVf0cLEs88XdYBqpU1O
 RsZ6VnYQY0pu6A4KaGYxl4lcEBlwhlqzFfux3hp5iMnRs9fxra+MIYWLBtKc0AfLhyA5He8GUOw
 rmTWIhTpGLAtfZSgSMezc52rsJkjZJYWH0uGcIRnoofbpuhImIcsNzo6qHumBVpuXm8yTwc5HO/
 QrnQVAcp7MXpeqENuo6TOlesP5wA61mDUy/q31+90YPGdQGvPifmfv03T39yUjayhkHodMG/u+O
 rCatvP6SVeHrqyG5qoZ5eVbqoM5haJI0eqqQ2c8/O5H97/ZaJwsQn3EPWwDTCDeQYjX78hsMzSt
 8XZV0e4HuclDnykT3qvLLwxHO+FmxW639mvzrpcB1fo/+sFs0FxArdMOO7YAOH9HGjn2bRyhXNO
 +5bIFODEGdJ5umsu/Lx0yBYM/xSFUAFTBBG9wAlBO9jOOpIArB88D0Fp5MYur8Rzfu+64P7V3yn
 E3mpOx/EyZc84BaOnX1fk776kPndqY9Jn6hEncEvh/hKx9JHA1W3FxXgaiYyMF4CftPe08TXMXj
 G/MGQ8Cc6sNuaqdeD3HAnTdZkf4HvZKBgE+E+H/H6mkMG3s6mh+IF+VLmOI0XgaSq5i6W4bNCTg
 Yh+6Vefik/QRtBA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: 76s17uuiroaappk1f69m5waeqe8s8q5w
X-Rspam-User:
X-Rspamd-Queue-Id: 40A21140004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797211009-230375
X-HE-Meta: U2FsdGVkX1+POiA0hkimq/eL7wo9afuNzqGS1JtGZplrpIDROERNE9FjFyoIs7iugzLAgkUOp62cxhyIPkcYY89tdW+50wOoMCazNT8jpJ8kFZwBu+rMGvBWLZ2rTBF2B6THTNRJEBo6vGIrv+ARQEU8F7RE+CVGPZWmECAVk7AVHePdMOaHLiidCytr4wnza0RGnyuzBS8sYe8vMzaxwlOlD0U8NX3qQ1mpzKOklfdA+F3dfu5w8a+0bFmYMwgMgj5cWD9nPAaQwCRkFtM3YEGsEFMBqxrHLezDmOu9fRaXJMf1cNOY9UG48qgbRkhkNEXV6XNL43bfiLyXalrsPNFbLff+sQSyDTtbITMETwRKwR1qvHNa1jX/hyBqkIfdIzbJFJp91nLlQjmNAxwY9UUwIJKp5U1k9YyqnEKewZ4keX+Wgp8kX+dsCTP4myUPO1pjoVP9OrzKnewh9LBFDOyllfOd8ll/yR7t9dJXepv/q2RFjRd3lxML/tr8nyvb1DqDNoJyLCpulckN8Za4uUNOAGlK7flUEMKX7b0Qugs1O7XUE0oQkROyihYwXUnEwENUIk0opaHh2n2sBEF2AmL+Po0opusPR8fSfstQjs4wZNlz7EmiJo06WAF7YoX1PrsxqR+lXAO4+nZteQXkYjx0kwhOauqTGkGrFi8TkdpB1CHj7Wqpstmc0rArAkjr803UzXHE96lBK41/SbaaXu9VmuV9RQ461zq/Wlz8R9SFQEuSgFW4r4jdvuPtyxULCGkWa/htq9eYq0Xr9CeMmwMgWlfg0nil7frEm5+e4O7XlDT3zYZB4jfSs7PtrjLif2Fm/h9hS01oxUBPvOFx/ley60g32a7F+0t82jhKgt8wIocxfE2LigA0R7Phi+YFasns2rSVWEDjNFHBc7SinGsxwlIf9S4+3ZnA4D6HwJ0vW1CrkeD1dJgLdpUh3YDqQACdNoojuUj44V7RbYS
 SoZUZ4cF
 78BwuY7GF2Si+MmlFyz45Bdj4H5RIzaRMCExiGAH5J5DMjQjVIfmFvM14asAvymhzJGNrC8bB4vueEpzugmA8Wt20ptqrxP466dhrOLp+9Nicy7yYke7FrPQtKVu6HPPNA2qvTztXreCtWvXtsTFKRyjxF/zX/iLIhSTqfNuq/UCwUH1kCG5WjmPhPNOgEHJtqzP9ZHnaVwTkTuRpyNRAwXeXjfgU0izWM9Bc5d0arZtXa5SdFYGi9AQRCf2nc/bAC1W1JafikJ61QsXLsf8NnnBO0J+qD+pZ4CjwZJqNJSdglAxXpN6F04aVIvCBS+urF/o/iXQGOBHIccbtoMpc57EtxorK6HroblzslXceAW4QH1SlhpdEw7PbXbfl0r9b1dJMWM2BOMw5p+ip5VnmxN8nEN664WwpRVaoatDNASc0vuQZ9zfh9+pUFCfCXjVAwlLyBt/AGJwVS0ikLefxvr0SZfhWdZzDzgoHRYHXMB4tG78=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:18 +0000, David Matlack <dmatlack@google.com> wrote:
> Add tests to liveupdate.c for the checks done when preserving a tmpfs
> file: A file can be preserved through a read-only fd, but not a
> write-only fd. Preserving it requires permission to write to it, except
> for the owner of an immutable file or of a file on a read-only
> superblock. Append-only files can't be preserved, and files can be
> preserved through a read-only mount. Also check that operations that
> would change the size of a preserved file fail with -EPERM until the
> file is unpreserved, while reads and writes within the file work.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


