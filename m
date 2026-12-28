Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34ABB606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 12:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cfs9GloY
Received: by kanga.kvack.org (Postfix)
	id E7D236B05B0; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E54E46B05B3; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6B686B05B0; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B4FD96B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:22:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 38FDA1A0634
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:22:00 +0000 (UTC)
X-FDA: 85593303600.24.C2BBDF1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 92463C000A
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:21:58 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cfs9GloY;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798460518;
	b=70fYzWWF5Tou7lMviuW3KnUPtRlf9Jd2qn+wQp5EW70uD8qzIC3Je8dVgQfFKXhmmU1htF
	n+kMkqeNMQa+s9E4ION29jcMzFLMRljupyVDTyQ3PZuR8/fLmT95JYsFD+SvEok0OJW+8c
	kLsGVXDYsKKe0kJQ/RleRIQJztps4mI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798460518;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZZcd/512g+/F7yrS3QM+Sx4v0+Af26Wk9/MrySxN4Kc=;
	b=xwoppdtfUHS3whhQgYq03k7VU7/wQ5N8Y0iZ5DPgzb26zCmTAeJ7yRoFzPgGZ2dp4AHk8a
	DMs3DqcqFBIDcShMmI7lMJQHPHfZzoWX+cAUBPWUF/fKL1Y+GEA4MJm7OISLi9xkAJKcjT
	pab5oCQHOfOl71ZXxh4dg9DjfGjMFf8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cfs9GloY;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A628605E4;
	Mon, 28 Dec 2026 12:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFEE71F000D9;
	Mon, 28 Dec 2026 12:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460517;
	bh=ZZcd/512g+/F7yrS3QM+Sx4v0+Af26Wk9/MrySxN4Kc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cfs9GloY0QSsXtxW3ZroVR/9kKDgT0ICOeLumX2tfTYrOoUHd0sAQhDdK/5OoZWEQ
	 fPHdEUxCX8ZRXqIhzwDTCGg/tgoDUhtU8fJBq7mNJKz8hsHvitlRxTXmKklH5U1j6t
	 UZTj4JtF1CIvf7bpWTEI3dpPMov+KIWgi+AQjZLN94gF2rP0VebL7W9OHxobLEGi2p
	 cRiBFaeU3AEC5X2fq/ANXl0PtIzRcN6Z9Fd++CzFpJFDCd5lCl9UJGKlUdKcEUdyiz
	 3lpgsrCNrZJD5Fm/BqEdxefa0KzDNjr50yXgxjWv8MVsD27sgBAiIsKU65R6u+E1mc
	 XyegmlNwPzLkQ==
Message-ID: <sashiko-outbox-290366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin
 its generation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthias Goergens" <matthias.goergens@gmail.com>, akpm@linux-foundation.org, linux-mm@kvack.org
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik
 van Riel" <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Minchan
 Kim" <minchan@kernel.org>, "Oleksandr Natalenko" <oleksandr@natalenko.name>, "Brian
 Geffon" <bgeffon@google.com>, "Steven Barrett" <steven@liquorix.net>, "Suleiman
 Souhlal" <suleiman@google.com>, "Yu Zhao" <yuzhao@google.com>
In-Reply-To: <20261227122107.169580-3-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-3-matthias.goergens@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:21:56 +0000
X-Stat-Signature: z7w5xh7i4sedmi1dca6wztgmaw8saqa9
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 92463C000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798460518-931452
X-HE-Meta: U2FsdGVkX1+qavv+zO7WPYmJwpe4Ns4Svlebwp2Nt7sBOAHiojFu6BRsBsqtIdeNMuvPasMjzrCzB1Wj4okxldTl1j9QeI+ycpRUDK5zYcOErFoWk3iMATaNQdal1yWmeTF2a/UBrxqTnzjStETIgl78k18NX7RKQjZyg1X0ky5ufJdujtOcIbCz0tOQBxZcq6+8M8QkPQgotZi/Uv8iqwUNt0rSHhW0W0DcDDyehF0krgZ2O9nizUg6fbNq0vMsYoLNcN55M5pq5nkvUyznkzTBMLcY8NahE1QxzHLz8wEuExjNP5Q3Q+8z/gMV4u2f3gQCQiuJ8ddjsySZdP7shOdAEXaTy155DianYdlVXvn8K8Np2LqutDkYsWkh9vHrIwx3oyLx8HKnFNowz5oc3fA7HdU45+60MhT3C8TRU3kXTbYKVIGEh1mSM5XnBxq9R9WbyHRv0c+qezLkT7EX7GqcWuXMu2Cnva6102vrMyJ4qUrdPxMH6pVdPql6US6vQVRmbRR+HkmHaN+bspBVC1E1sIESuiQwac1uCGFgkzKn6qzdh9YIValYLcyexc9VPJpH5H2HGo9JsOJSizZgOz6m9GbfFl+leXEZjbiflHHmiKjcEfR4ErmKCYzb2im41UXFhM83Nb+k8zNssoLwDEq5P0q7ScMroxUBqkZOw5Z0iREzEwmL9yt8f69bAMS0QvixEHQX1QHgHBUBi2YI1VfgfY1Yy+PId7pFL5Hyr+QqxVXXH+K6RUI3HjIDPChd0iT6kpu00BhxF73VaSJM6PCrIPGI2/s+vqMiQi5yZkD3HXfkZ+rRdWJbIdqiESV7yD5Q9FuWAQox5hCPzoIHKWT+NcxXUdM50H7PwOiuTotgKkJ8Nm1Hzjswbsn5vpjbSIfdRUBexzMXPIp1zLG7nhPAUI5Ca7xALvJUi9pUEZxESoz37znyvh595fqrjyFKd+8c2Frlqi8YsPyw1k0
 dON5pgBu
 ole/Ylbenh5FMUIUdTGfTQejjMT/vECE/DrqQVqOqNYKNDQyXB/xbwvGdZI/4RATFS8JU0BjBakvAhabqHzE83sHDwUcw86xMXkB399cmqVpDmwtq07l9aXxOZ7NX55ERsKsiXYzYsvQEeXtZWyieQ9SZ5JVPFUI1nwVFFEA3lcvOmmVmU7KYE11GTAL4y4vQGdD3J/jc7wr9WVdk5V05dHzYTAgDyQ/b+KG4H/nII0VYTGpkCeQEnxk1tUAbDVe0VaW96uzNDSoCIKm7PBxhjX5X/EFpIeOSJzswdCGh6iT4hLqcjo8emrVUsHHFe+63nwgHDgMs6X14igbngafCr2a8+8tdEfkHgLta/F5DAeUVkYdU6gP+m9oYb8/aboLVejxrBBB8n2zWn2UOuYo7fmGTFSA07ZtFg9zMvQxjpKq6xDa6bHfa05kioAEtaVcDlmAkwfFWeWk51NhyU2qH4YLw3SR/3M/VqqBhwu9t4IyxJdzm59nEXRWa9v+xkZ5SRNasEyxmyX2uAXBbGya+5TGJquO2F9VIJwr2c1g+h/0gx9cTiP7AEMLu71EC5G1YejvZ09VQ040eQ8IYnXspnj6Sfm/VVnUrwMe+XyukoB+OZpvV4Jtj2k4KFMWCB+sdHih1S7h+PXQfZYuxCWOfcO/ztjdM+PJcNsay32GvD9wisXUupX4E8tpHoCuE5Bc0zL7POix7sUGfXk3DU+xiIC7zpeR3a3jw/7wJStF/pxGN6EYLIBz9g+MjDcmHxS7WeAjdaP7YxN1swmLhC9msleFgVWqgk6boltfdN/fuoB1MMHYVDhBHx76rWFJgkl8dXb6Dq+72UqHG5qWHropmRroELQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: scan_folios() omits PGSCAN_SKIP accounting when gen !=3D
  max_gen
--

commit 3bd61172cd8d7cab4163ec030f15d1f0429f098c
Author: Matthias Goergens <matthias.goergens@gmail.com>

mm/mglru: don't let a page held by another CPU pin its generation

When isolate_folio() fails in scan_folios() and the current generation is
not max_gen, this commit promotes the folio to the next generation instead
of keeping it on the same list so it cannot pin the oldest generation.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index d5f9732af11e7..d1b1e71dee486 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5252,6 +5252,18 @@ static int scan_folios(unsigned long nr_to_scan, s=
truct lruvec *lruvec,
>  			else if (isolate_folio(lruvec, folio)) {
>  				list_add(&folio->lru, list);
>  				isolated +=3D delta;
> +			} else if (gen !=3D max_gen) {
> +				/*
> +				 * Raced with another CPU, which needs the
> +				 * lru_lock to take this folio off the list.
> +				 * Until it gets the lock, don't let the folio
> +				 * pin this generation and hide all the younger
> +				 * ones from reclaim.
> +				 */
> +				int new_gen =3D folio_inc_gen(lruvec, folio, gen);
> +
> +				list_move(&folio->lru, &lrugen->folios[new_gen][type][zone_idx]);
> +				skipped +=3D delta;
>  			} else {
>  				list_move(&folio->lru, &moved);
>  				skipped_zone +=3D delta;

[Severity: Medium]
Does the new gen !=3D max_gen branch omit PGSCAN_SKIP accounting?

After the per-zone loop, scan_folios() only calls
__count_zid_vm_events(PGSCAN_SKIP, zone_idx, skipped_zone) when
skipped_zone is non-zero.  Because this branch only increments skipped,
these folios appear in the tracepoints but not in /proc/vmstat pgskip_*.

Calling __count_zid_vm_events(PGSCAN_SKIP, zone_idx, delta) here would
keep the vmstat counters consistent with the tracepoints and the
gen =3D=3D max_gen path without affecting the moved list or loop exit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227122107.1695=
80-1-matthias.goergens@gmail.com?part=3D2

