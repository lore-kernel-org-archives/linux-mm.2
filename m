Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32E78606A685
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6HSDrXh
Received: by kanga.kvack.org (Postfix)
	id 121176B05B1; Sun, 13 Dec 2026 20:16:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 083086B05B2; Sun, 13 Dec 2026 20:16:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8D3C6B05B3; Sun, 13 Dec 2026 20:16:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 847F26B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:47 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D7C8EC0228
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
X-FDA: 85540824012.06.B9B35A6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 22DBEA0003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R6HSDrXh;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211005;
	b=Vntftqgu/rRjEQGzRqDF+ratJPqURYNxSFHxD/vSVlJGoxkoYFXHl9GgdbdlgGR7xwxIb8
	mAajLl22m9z/lv2/47CPq3pw5mgGX9z7lDTsuABh4V8x2gwWCKvpTSwyUAf82VajS+jAHl
	37EPnCiWT3ZCJcLSk1Hw2B9NML8s7Y0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LZv+yMHHiipm0QDKlAaHz6RmzpcoNbdiAdRmArKAnM8=;
	b=vdomaWH4OvHqsan9h0zm+Ouf5AVbfbhhNdEIqrTyCa0my/zlwViz23r9tQ+DAi3IANviKs
	kVgki303HgEZJjtln6754CkaoDpxX7t0CvaGg1+IXCbIOKiEUY6iXVrAgheG1f3hwMcMUY
	78WHZ9pdwB0Pyh0q+atp5H/f2nFIFyI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R6HSDrXh;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BAAB460267;
	Mon, 14 Dec 2026 01:16:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83401F01564;
	Mon, 14 Dec 2026 01:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211004;
	bh=LZv+yMHHiipm0QDKlAaHz6RmzpcoNbdiAdRmArKAnM8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=R6HSDrXhwL06jmZG4r/XsJ77BwKR7bycVJdwggfwcZ15ftufOS2DY9agO0M63X3lL
	 4mHQQwO0CkUDsSkWODUdjCbI1fk98nSdbUKhniuyLUbcCtdNKfWumC+jQmchcsuhTd
	 oI0ub1PoNvObf/757TSZdRd4KLHWeZ9wSVJ+8sDM0CTjpbcpbkh7FECJdpbh+D7Z6G
	 yPLFvPpCuF6pRRC5AeTRkahxPGAK8i+nuDo7sfScfJ5zs0/GFjIuWHrwGPvrEe9BIZ
	 GEINPQ1TqXEvbGKjKWb+eIlhJ+h0jWiJxzOS2qr3hjG9VEnzsuputIUCxn0EjP1s9i
	 B5S45HoCVNs/w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 07/18] liveupdate: Add helpers to track the files
 that LUO manages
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
In-Reply-To: <20261123233924.3970932-8-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-8-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099443.2127881.14459294735711277437.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=571; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=DKwyLSK/EiZHI1PSK86BOe3n0uxOlJksqMh8wo5r3+o=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1zdlMnuOkmIZjGxXSK6U86JWRKK526fgiF
 jmxiF4NmHiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3kVBD/0YUd16ct1WiXRMPODEm03UnJm6CAv/E5VvB9YXVWQhBalUTZ/cPs8nSFcYrcXLNVsx7y6
 Ss94lShj5G18UUmQwxnXgE8v1U99Zmiyw1c3Ah2he9UBTFlyKFHV9560iU2Ixb8FM49wFNrubqb
 9lOiLnt8jMytpKUM2LwMe4cpot1zfHPFz2PGuULyj6WkoP43PYf9GIRC2qgRkn9ZrDoRQ7Y7Zhy
 9+YIujOPHKVoNVLZFHT9YMwfhrnPR2/qivNO1uj089HFpJly0Ft6ed0ud/Q88Pze0KIbN/TeZdT
 UoxHQLPbwyxLxMRmcvFQ67DQgGrZq5p3YM032SYdZTEzDrOhXM3F+pXaisRNCmvpVtg/HJa9jdk
 s76RuvGlqQ8gVn7s7KC9hFsTOJXiBDEwVyIpf7GvHSQQwKvawR0LCgaIxI+CIsFZqPaMUEmpgFl
 WOynvLlCGDRwFqlXajbE9+mI3t3Nb9A/zzcuKYP/RE2tNJ3TK5dSSa4nRKKPxeu96SIkk1pueC1
 zIO2OalnirPH22/tSIAdM9B3wPFIbkJngJH2D3r6cafxsjhadp6UYBYVrkE01xWfaXinNq+nwD2
 ad5kKLo3u906wDqEodjZgRBn7eb+3e+257+zcGozLA5J91flYbHP/4XXDBnw9fCAdjuDU0CdWCj
 gF8Q8dRSy33VaTA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Queue-Id: 22DBEA0003
X-Rspamd-Server: rspam03
X-Stat-Signature: 88jo6i3stxthgt85rq7wiws7qsigfm96
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797211004-258015
X-HE-Meta: U2FsdGVkX1/pGekHi+WrE6G0W3QepFQQvlhX2ibXZfi6/CsXnrV8g0DHs7MbE3hRr7M7BlhG9F3T5Yzkfb8QQgs1iB1ugdEMd8k8Xhrx0qdJguD2BvDPMXbTh5JIwqcCHHEcJFVj9x6oaaUMWa8X2Pri9X30+eQUwW+oG/ccQcxNgI0Yr55nrjrOG26yNNCQEQxkvRsFHcLT4jBbUy0KUAs4Bt38GSBmg8NOFx2N5hRph0TqWters8vfy/IUN7TUS2qr44Ox+Ssr2mGEbapE3W4awTSXu8Y3pb4UAb1uZHTQWqVQRm6G0e0AjXYXy9rLBZhNEOi3m9FZgyKvodH/jz5gp+1M6pm6UyI8UmYeK/TXd/gUQtldvHjk8LGsWzMpJeTUIVL62RuD5iaAQjLFBoLgpsit4SQkvh9n47800qKyuRJoj7kATDpX/NLEY7s5NXrYQSe5qyFN6AHggf7a0/5Km3z7AP+rIDCOjWoqJ1eorVWd74Mj/8q5oXf7F6Sv/O1rEMl/V1YQkaKe5XUF8mgc/KMPzIrWeO5j3bpURQ4iwAxcd50DUlKpqzty+GwYxq/c0WjkoP5OHuPvoNEVnyRIIVwai0h6Oa7rd8sBPMCEylrp0qU7Gj1eB3gZlCYLNSk+xE/rFiczPkJCjvTrXupb0pbA1p33QYAuEhWzA0evxTfQGZF7hK0m9jpMEVfFeexIh/tuIwqbTzIgmbk0GqceMyyyDRJKn3/RfBmiYP1GXZbEZJ9Pem+XrGZC1t6TPCHYq4POJORFHNvqQnDcfAF8tpSKe97/SDMiMaZLKbS7Ku9LCiv/89JSPuHFBkF9WsG9+djvi1XreL/C38jZZKB+NbKjf6aGsogsaJkKe/jeA9PFRRI9+zcX3gJXMc1OA2aAvJAugSB/CP8KXVPgU8ir4UL+8uuHNl7w82vIlC87fHknm+ZNd3v5VHlOJVi8wPTRXz2uNMcY14gLIrI
 VgUaaXyW
 vXF41tGRkV+vJrwOoRC+yBRNITJ0yImSHGez6V0wvY2GyoY2oPDJVLoM+hQXI5RU+dv8sYL7xbbzlMBd57PesPVz6Xp18WCNEyZTWoOt2vWDx5qmJE5RvAFUhcdXTGjw8iQb643JLaVtLWin/uUwFdEJBN4qy4tiYm8ZS0o00vJCtaLJTkbgB08WtFmF84JJyg/fzM4+dJarB2Wq43o6nKQdNPq1F4WpIPCdjnP8L4WMSGyfGVtEPN9GUQUVWxtvuhIh/nkf0P0bwTYsdR42U2X0EvkUwcmdBRxj4EXIhBV0mQV2hXtpdX4mjl7YlY7GlmR48O6aQ6u0WyeYqPsHJhsOaNfVkcbEXtXbcWMvOn/ZJvTMVv5vuZsd/2DwDc5zMuNnL6L2slrfnbNrxtqz91KSuw8Ln1WGA4Bggsbon/DXeAxSobPsYFQeuupg3TNDqOVv2gTIWZ/otRX29BtlxxOT0AXqm4XryjqBn/hk0nQ9Ip6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:12 +0000, David Matlack <dmatlack@google.com> wrote:
> Add luo_track_file() and luo_untrack_file(), which add a file to and
> remove it from luo_preserved_files, and use them instead of open-coding
> xa_insert() and xa_erase() with luo_get_id() for preserved and retrieved
> files.
> 
> The next commit lets file handlers make LUO track the file they retrieve
> into, which adds more users. The helpers keep the key and the -EBUSY
> behavior in one place.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


