Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45704606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3rllAEV
Received: by kanga.kvack.org (Postfix)
	id 6C5FD6B05B2; Fri,  4 Dec 2026 03:55:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6774D6B05B5; Fri,  4 Dec 2026 03:55:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58CB56B05B6; Fri,  4 Dec 2026 03:55:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 349686B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:55:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BA569402E8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:55:32 +0000 (UTC)
X-FDA: 85505692104.22.AE93D92
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 301A51C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:55:31 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J3rllAEV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374531;
	b=6sxqTxoekEbe/AF1J+pi15fAeKyYEivgvE0sIqgZdMbZY/yDlKRpK5X+LGWQQiheIGNHPe
	haUJWW2gb5+0L/LjlPSMqJYSozIa+B+QKAL5aTl1QEdMzUOb/DL9MGg/ZN+46b/BOyEvRK
	7N2P1rxGvG+BIbsUt9r0Bv7+2tZNxyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374531;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l1vkf6R4NBnCgT3F4Vv6wCZTcmQWs3ZQ3zhUQv+k6l4=;
	b=v5vIaFgWjSB184va3n5DcULxSQGWVI/EAb7QhQ4+DdfIwv0M+za9po7zHjLdmNmBe8pPGn
	DClDABSmMO7CQK5f8rZbNEC02WPH1KDZApYm64s9xC4SN5mCQ9WzdOk9zC7oNI32K/C70l
	yVF99jcEOgr9RU4nZ9m/DmKLOQZxRdk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J3rllAEV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9C2861137;
	Fri,  4 Dec 2026 08:55:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279101F000C2;
	Fri,  4 Dec 2026 08:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374530;
	bh=l1vkf6R4NBnCgT3F4Vv6wCZTcmQWs3ZQ3zhUQv+k6l4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J3rllAEV2GMFQqUNRRM3EwXqZkjuIVXiidHNVwT95VdqBoVcZMMgB71PM6qQMwu8d
	 Tk1ZLbL7F9JJJwFcotjRSPCt6EAySfa4l27ndWAgHCyBv5P9s4ln6OHLUIA6LpJnJZ
	 8WB1Fwyh3DZmKwc4YoeULHN6W98r7nI7K12CWNJbJLTOjoB+I8aa+w73bcBlyzY6aR
	 tT79ooUWxncbdo7XC8lzRCaYdJZymAmCpPcXbve7UmAHGAxQai5UCto22xey15n0PT
	 k4ZmHB4K339i/yckpEX7grS9esjMjGLCuoxSG3lHmRzs4Lg/JbBLbqcUJ53gS2B58g
	 6j9Tfqy7iYSyw==
Message-ID: <sashiko-outbox-249443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/vmalloc: skip clearing page array in vfree()
Reply-To: sashiko-reviews@lists.linux.dev
To: hu.shengming@zte.com.cn, akpm@linux-foundation.org, urezki@gmail.com
Cc: linux-mm@kvack.org, baoquan.he@linux.dev, zhang.run@zte.com.cn
In-Reply-To: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
References: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:55:29 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: r6nmwhe3kj8hfg78oqpfmc7j4r8r9qpz
X-Rspamd-Queue-Id: 301A51C0003
X-HE-Tag: 1796374531-568788
X-HE-Meta: U2FsdGVkX19vm0Ci5rzjpRj07utnXsRHftGwnTsQeSMNi4bYBmH4bWThprlsOraE7au5QY9q9+8c2533GCZR6GscTu996vSG+CjmqJN0Be4GghsB35yoCOYYI/QEjBN6PjDRa0FfCcRibgTTJ9JmZNWJRPq51z7riNpJvv0rC2pJjHjx3f6mZCBhfBrcaWzCKzA0LOh2TiOTFo8OL/SdhvEwb9GUyAp7jWIcuZh0wZhRkK6WLAPO9OOr98uRPXyT36xwROP4EkCAxXfdwgXItw7rpK3plZp+2EB9KSyij4D0bM+xnSJz7mQ2RRwvox8PU5r8AcWDxcbmmy0DufuCJfaNxUpHwwssBvrFYOAUqgOhjJCiYgstMavZXKqWo6pnRqT6rJfedHnzmTEyGyv3zzgqR81pevFjjeu3u6/0ow0ghG4gu+7VzHVv1T5d3ll2giRhcLqtQY1sz+9aVeKfjVklL4j38zxfa+KaWVZlvem0Ryk6IPZHsVEad8EcPvJDYsLUTrYkzYPuz1SshFIcLcvznxjDgxlhr+UxaHCRGAlBcGmQgqAeR9T9jb0Ha5KCYNpeQUxSu0Uv+gYFZRVQOiFEUCs8MXDHeSMnxAdoJFzJSGRRhjOVyd4o7Tv393Zi2H8UuLv6/x0ZT5PTZCo8wfi0StlmaoA5BVkCvt/JV7eABOW0gRqNoenBW1jL9pJQyDrHHc/tZglJbeh6pqZM608r84KUUYdu0kOmf6N8RRlmeutC0qRzhUix7t20beedzASE5fT3v4hNOAG9yMxJHJK94El8WxLO93iErd2RojunMJV5Q2w9/gty93rhI+0sueec6RawH0fdA3i0GrG4P6NjYm0b9d7r4QSh20bN5lwxwVxmiJgQ6Cc1ftSJnjZTfKyTI0DO8gXFcdAYpJVnoCYFEGh1DakFClDY6AtY3y8OwNTu5xVa/F2ZGld1s0NlZEd4nHGDksG3eqRQHPn
 a0u7I/dx
 2cQIw6p/KIVmcitZ0lADEAV2bWZ+FEgI6NQP6XiQIZQqxvqbW+3ahQLxIC+BRlu+rN0yuFYuBZUdna6f4C143mI8x8yuFQMsgvNNdXp40w3pzP3vpRchY00atvjC469no8ghHoVf5k3ifCaJsWl2qfQ8dlt4UxjwQ07scdSJN4zU6OugyloYuaEC0XSRY4G9HOkKTyouwzXmZe+X0SiGsHryz41jAeGAEUi6qK4JKVEfG/b3UZEcv8oyKE9R3L4934oyW3t/SUi1eoqSTf3mW/OcuC8Ozr/DdDHCdnuLO48PzW72ksf/QmBzvEo6JVzxNnlumbynwD5ct9Eeie8x/p5NaEsIgE19dS82FAUcjMK4gLJxjw1ROO+lQJPk7Pk3dTQOaComNJDH3vfIurcK2RZ2P124FjpPLz+hF4zikIRp3YrNvsTs5OjngHro8bHdTu9WHJAtKOJEW/H/YR9VG519v9zoZYWHlyLmTZTF1WiEMP+b/uEtOw6d9ml31b/QrVqRJHerPFw4J0rFRnR+GPCdPFB/901zlG4+VXPpD7DnCZfXPTxGtfIVFO9mA9RN7hdCWw5+S0OtDodvHzcvz5nNTbXMdCt+eFhhrPk9C5edt7fPxzCzKmm6bCG4CS9Wntf5Udq/8YOKi+sm1ZSL9dLXulGypO96pz5gf9kvCSlXW9RuYZfMf1+LVkuZjq5nQcWjiVWPQO4jxWAEJJ3+eELIs0aAzHP9TqYSlxO+ksGsuYpQy1DShQk/T3k0vDfZ/ZFh5zJHCvySnMXWAyIdz9/sqUa/tbL4pU0tI5roDSyBnhmHZKWp7CX1UoEbm0E3ehxi8X6IJgAaD83j/hGQlnEfVriDv3pYLYC1ySHJXfSjowdzunoI9RJkcJhIIY0XGZRLxsOkEJAG6V7syCtRYDf+KkB7xfNcuNMgroHKn+PPnqEI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/vmalloc: non-canonical Link URL and transient note in commit
  message
--

commit c4fd1bc38db7b1ac4f4243db8fcb4a0dc697b4d8
Author: Shengming Hu <hu.shengming@zte.com.cn>

> mm/vmalloc: skip clearing page array in vfree()
>
> vm_area_free_pages() clears freed entries in vm->pages[].
> This is needed by vrealloc() shrink, which retains the array,
> but not by vfree(), which immediately releases it with kvfree().
>
> Add a clear_pages parameter to skip clearing when the page
> array will be freed. Pass false from vfree() and true
> from vrealloc() shrink.
>
> On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> unnecessary writes when freeing a 1 GiB vmalloc allocation.
>
> Note that Baoquan He's ongoing VM_SPARSE series adds new
> callers of this helper. These callers should pass true
> to preserve the existing clearing behavior.
>
> Link: https://lore-kernel.gnuweeb.org/linux-mm/20261129150755.191662-1-ba=
oquan.he@linux.dev/
>
> Signed-off-by: Shengming Hu <hu.shengming@zte.com.cn>

[Severity: Low]
Should the note about the ongoing VM_SPARSE series and its Link trailer
be moved below the --- separator?  Temporary merge-coordination notes
about an unmerged series do not belong in the permanent changelog.

Also, if the Link trailer is kept, it should use the canonical
lore.kernel.org URL rather than the lore-kernel.gnuweeb.org mirror to
avoid link rot in git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203165513646NP=
jqNhu4nc7m3b7zg9wRc@zte.com.cn?part=3D1

