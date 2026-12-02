Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB99D606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSJbo18e
Received: by kanga.kvack.org (Postfix)
	id 748386B061A; Wed,  2 Dec 2026 10:05:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D1E76B0618; Wed,  2 Dec 2026 10:05:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C11D6B061A; Wed,  2 Dec 2026 10:05:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1645B6B0613
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:05:16 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9FBAC160347
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:05:15 +0000 (UTC)
X-FDA: 85499366190.15.85FA79C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1C05A0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:05:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CSJbo18e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223913;
	b=lQrFspDfRjCEx5toTSL7RfVkDZ3UVLfj81QRJSoSOo9D+aDdzJZOaWBXCGsCJXF/DwAvvA
	j0ovjLTYiuTCyQvRT8h/f5CRe11GL3Libc0+5qwq9JaRjv4vwWV/zbZA6AqolocHKUDhqa
	WY6D4527jGjsAgM8sqFyT6hvsp2EBBs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223913;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cp+khuMnN+3AbGZQVR7rtg5KaYoqx4CzKcf62KkDwJM=;
	b=RkgadS+yBOZFffeW7Izbud9eTV5nfwNezMLNZtXWLn5mLGeIyr/+p8fkTRJXWE3znm+47I
	cp9ei/NRS5BY2BGcBotZ0ckWDVCCriiPthtnmOCb+0jdgP4KgpdgdQcyITc0ySNq84YFap
	WiuK/YXS8uZPpDVELSiYwtH7jN68unY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CSJbo18e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1AA5431CA;
	Wed,  2 Dec 2026 15:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FCCC1F00933;
	Wed,  2 Dec 2026 15:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223912;
	bh=Cp+khuMnN+3AbGZQVR7rtg5KaYoqx4CzKcf62KkDwJM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CSJbo18em5bhNSr1Jd/Et4LGxfzS3M5v68dKLDzSTwbLdZLd9ZTSy3EM+pebeiisz
	 sQ0L/xiYj+q+dgFwCGAPr2qhHgtR+eQzkKdDlkHRRkklT09gDpozSrHVq4aZSRlwbE
	 KTNXOj/iCTisk/HIEUbpMc61OZJ97jYIISioo8k0H//Has1QqLPIA5oGRRbATxXakY
	 BOiqdFXdcxBfkB2yP2edetDfSHlzhIm1ORr00NGOrG0ZlhSL2GPdKZOm48pKGJYjgd
	 G8YHT9nWLqNmT1QuJepEIfhGrUwQc6D3NkZlwRewx0f0QHvNM/yTiD6kjUl6f2Vw3A
	 CXFxAJ1AlXFng==
Message-ID: <c5a883ed-5d8c-4fad-a911-4c09b1a70acb@kernel.org>
Date: Wed, 2 Dec 2026 13:44:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/secretmem: disable memfd_secret() if secretmem_init()
 fails
To: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261202113847.1412019-1-rppt@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202113847.1412019-1-rppt@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: szrk85zad7h9q36rw3db6nxs5897x57y
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A1C05A0011
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796223913-916986
X-HE-Meta: U2FsdGVkX18G1OMJ+uQpWBapSskWgRREZbA190RvZC8CC7xJaMtK0VLHKFz3xfDxkYuva1q7nvGSo25t9Feh/X7sV2dYxqlATusSvW1KdwY/YthXBDgqAIf8ziL0EtRm13hO04bh42x6l/vSxXX/7BTUsQphLbsnEXuI3BzuK4vHm7vWAURG9V1mcZT4ZJV7h/Drk/4yaSNP1uEFLyBgMZDXkaJyByGkFc6/aPFZFStSru3JH6prIfAlOHReaVmLAMbNXPwgR9PgHX1Nt2SPi6Bvd0NDncCQpR6VdWv016g+IXYcW/0KKJloJiXdZD/r5A6KEo74bIoceVCn8c3d2wuajSjLa1065mXPO2+dpkb6SWM7rXLKeFj3WrpGX5SUSuWG9H84oW5YtZj/pnfa1Jbwcej25kHSlm10lIb8wvhlA5rdNM75CT8M4JFrXGTRy+/cHv0qGp+DTNlvzKvH4K1BCrWfUz2dYxjDUqTIyk5IBWuGuJyTi3035gzdhBg1dP9Sn9AekVKIMyZ/m50GQQyIjjEWQhZHUBzON4Zp4ad+pNluVduJuWHzcIkwvaqgYwGUovG23kZ2k/06uUBCHrkj9amH7geE2F0EojGRNmBSYHIUeDwdIW7Lpr5H03kFuEMNPhs1TW0uiIa+a/iTAEiZS2qwNywriFi0zGrVUT+JHPaJ+l3XvnwXPR/6o6meOGfg/AjOVcbh/5GfT10ZK4MfVU06CUfWl95w9t3H/ANlLx5WfJ3Xz3PpBDP4DWzB2GBBlPp9/WGGDUByOVp0lT4IVz5voUt8mEXZYSJpDjs/74f7G8iHDsDhmsb3YShvtue8gP7zoG1q21DodZfbx88JQSTbm2cMyA2hkPhzAFkYSCfdJ11fYz9xs4ZXSf3gkjYL18PHJ864euOD23Fzi8+Hcsf+Bip/KLbJUcxdgImtU0XTOrVaERDizMjeBzPJ4MZBbTW0gzNeBgGVw4s
 pcSYyu8P
 UEC9yyxECMAjWM4F638Npg289trQjwf+aTLmfky7vLCy6Nycppw0wra9vcnD+RWpG3gFNYLUKvnO08B/3QooR1EGg2cvaW//nHNQq4Qjrt1aNH4fFqPFNgsAbBgjP+ssSPAbZmrRT0IMLx9MZnkfJs7aWO37XNLeTbm5dC9aY/voKaCzohzEgDfd/QLXedd+Q55911kDlS+vfhfInofZKHPLLLgWS4AMTh0pasNjWefK1mW7w4y0i1dE6ERWyNySeikfefwF39A1SEJwLnh5d/v1wAW7bcZ2xTzeva9LfGYmiRXKWpTL9SnrXIHg00H2vqWs3oC/lmNkY6qWF/tq85teBztQh1x07I6L9IK2wM1ewTEdx2NbiDjiQGJXSNU7xQeCiwC5H8h35Pme//XDy6THiDXLfLyV/SVlGehTWqzBNmBRQDbbNtLJSUdo7OQp3gukZ7EFRs5Ostgamv5M4WHIgHXNw+v11HdrRojIsyUGqUzekNQLTgZTdLKZn2EzBNM8GqDNmwPdnLQxyhTcJXygRH/BYa6YPH65UyeGSAg+irQkaPDOU3Czn0dwy9GA3hqlL+XVLiBPEpziA8caxVDm10GnDZ2uM8LxEFqFJ8PsqMiM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:38, Mike Rapoport wrote:
> From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
> 
> If kern_mount() fails in secretmem_init(), secretmem_mnt holds an error
> pointer, but secretmem_enable remains set. A later memfd_secret() call
> then dereferences secretmem_mnt in secretmem_file_create() and oopses.
> 
> At fs_initcall time kern_mount() of a pseudo filesystem realistically
> fails only when a memory allocation fails, so this is unlikely to happen
> in practice.
> 
> Clear secretmem_enable when kern_mount() fails, so that memfd_secret()
> returns -ENOSYS as if secretmem was disabled.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-ad411cd2-f343-445a-b61d-9fb3eb712762
> Fixes: 4eb5bbde3ccb ("mm: fix dereferencing possible ERR_PTR")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---

Unlikely to happen, so I guess no need for stable.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

