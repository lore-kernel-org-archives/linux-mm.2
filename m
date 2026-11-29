Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8CF1606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daqxdtez
Received: by kanga.kvack.org (Postfix)
	id D03516B05B0; Sat, 28 Nov 2026 21:28:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB4336B05B1; Sat, 28 Nov 2026 21:28:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC9AE6B05B2; Sat, 28 Nov 2026 21:28:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9C2CB6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:28:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 33CA51A0764
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:28:13 +0000 (UTC)
X-FDA: 85486572066.20.BC2D1EB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8FD5B120006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:28:11 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=daqxdtez;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795919291;
	b=AFazKGMLSIGmzDupgZ0Nb7CAReQZsx5vVwMdgPjeRg4+gFJ8y8jpwU/EBfkpsI1MUWabV5
	g9glZKwS0OaXUXxygpqmDhgu/q2FUQ/F1WwMaqy8V5dkfxTVuT+fRGB3lK6vH0XWzUEubM
	zgNfQtN+r8l6Bkvzsk2O0TE7HVLCAq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795919291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rP+xiQAwOfB9eVMxoS58Z1i9Jwm/25A0LrdeC8cZIA0=;
	b=MHIMaiAQ7DfNZZyfFHT5+wYStPC3K0kw1+klsdK0ikJ+SQ3Hf7xovq9s2qAQiAYLL3rHoY
	PWA0fDLlKVtvPh0yIo1h+gO6IRthG5Rr8ajEBHsJfRazc6y9jjoe8lBQ/MHuldvF+5rsyV
	4yyHXXO6BZ+VvwDO52TE4BdSOuJEdrc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=daqxdtez;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BEDCD42382;
	Sun, 29 Nov 2026 02:28:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C5DA1F00896;
	Sun, 29 Nov 2026 02:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795919290;
	bh=rP+xiQAwOfB9eVMxoS58Z1i9Jwm/25A0LrdeC8cZIA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=daqxdtez+6nbs0B7rAc1JJnOGqqcaaNp1/rQ+C3+NFT/drxCKlGL20MYnEFbfBDT1
	 CuAYkaYiTZbRotpihGnScjn38Gb4+E/G/2+/tQUGFO9boN6v92BlfwzN7HfrwOZE6P
	 5ZqbwtTAKzrp90xlubIKWU9wHt0Qzilyyy54N/+JQp1qktaZLXG71MOrX65IrbKT59
	 i5uCUrKZgu8Lm9+S/0gSh9EfxERrsas3Mz2w0p8hGJN9znQ8divEkH1EDINzIiSUn2
	 YRUKEaciWlK+1gxxYru4LNy9XWMwz5BA6XFNLQBijSnWZ81YOsCJrOnZPDBUbt/fA3
	 mwN0YFXJtKlbQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: Re: [PATCH] selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Sat, 28 Nov 2026 18:27:21 -0800
Message-ID: <20261129022757.169177-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129020003.45921-1-enze.li@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 8FD5B120006
X-Stat-Signature: nsheiux394kh1wdnpa66mgss1qy74ta7
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795919291-86918
X-HE-Meta: U2FsdGVkX1+F30bb7iOGnIhmAfYo9p5dgd8cqdkBhUcxaoG0aU0TrAy5dRVfhle4GEl4qUGsJdSIQGfbDDeyV/76yszV15rzQ+TBlYmaelzdTnPfqdpzPJ7CDvaGYm5Mea/vvHm2qw84OT+VAWzP5EUoa5tq33BnI60M+XVOr2nkp15gRlXc2PuEY1yqOsdhnCn19LMvrzgFucmtDJDyQN2i0vd/fQ18KORNoRoiRDX7ALaxNsnxWGHj5qYiVWApwr8ebAnsfYWNVpQxK3bk4E4rpiM0CpL2CrVspOvr/O82WLVfGnSygIYzrDiKB7w/R55LKKmQWWWV5ROb6+TwxNCozXe4jugXwUiIq+m5sCu9xbAgFGOyhfHzWR6YgvJyq526lTF0FH7QiPzsiLGhXj4v2g5U7+x+GW7EcStN3/CI0TlJT+X7k/BT27cKRrjywwtDiLTHf/Y+NSBoXL1EWtdbwkeIrvyZP+cc9do7vuu/Ag0sGQq7dRXAIfayMUHBuRL0YqY+MB+HISKLzELHWQ1H+Mo72ap+H/n39uNzpoTDeFt6VBwXKEFee1X2iXOVGQwGSrVzGJ6/WcMVs8sGaHDrlblTFA6wN6uFYRYe9kWGHxr9VPu/ZnwGKgkyKpP7798dDy0qq4dcuyGjDe/JYgQJBvp/mTkZeZCcTR/g+8yhixb+BU913P+l0zab+/sKhZyYWU0ZM+LMTODrsjr7Vf2Ugd+RxghRO3ktLG1CSSBPYz9sRzLK2OOz0Ifp03nN6u999I9eRh1MPg2XWZQS0ghAUS/oFVP1MWiMeBSEcCoMn25ffAL83zcQrX0sUGTiRyFgqn5/fYxhemw5AYRcfL8OEJzUX9yr4CqEKc/hUDtdt5Q/lPlOad0YXDZ/Z6a5pjEcqcYIEFMUh7d+OfM4QOtnP7JWt9WIqKhiJYSvN8tFS8Ai3wJAgPbY3MEQmDMTHOM1lqQngLpLce6EeW9
 QsHpg5vm
 XfQoZB8n1xyNEiFPv5Yq+To7vNi6lcFsof514G5aBiqo/UjcVuvY8ECFzDQkRW9kMXju8FssMA4Z19Epjg4Ip9KeEkwQoshTrbfdA4sPEP3Qrfi6zjYg4emEnBLTVI5Po3hshD5/I/N/AjtZeQ0/Xm01dER1xO1LHkDHY2RyJICPm9nUo/4MT3vs3r3BbUQYjUFEsFJtxlduI9Fh702R08WCp7DqdJbceyFd2hxVya6+kn+21IIGGkWWKRh5kj5sZ3FzUUZQvVYoin/Ipe0aVu/0bAYiLAxJNJf73k7cN1b4ZzrbOmqB4ciCZ95mIkylRqr4Nw2sMVsuE9UeAfokeWxYJ01boWFLDjOHn6Se+K1DPgCYFEMBJ4Sq00v9/2pkOHioL84HXRL6rKDnnHDVCKaVkATSsp26DDiUhj0hFt5wpUtstg7i7Z4dIqkpKsEmzVPyVkZ1l/oi/rQSO/Z0/k/Twe/JwF5dQvT2YULycw3OTxcrYbu3DLZUYkNVPyB9jqniND6V2C0RYw7CRp77a+sEyHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 10:00:03 +0800 Enze Li <enze.li@linux.dev> wrote:

> From: Enze Li <lienze@kylinos.cn>
> 
> The sysfs_memcg_path_leak test is the only DAMON selftest shell script
> that does not source _common.sh.  Instead it open-codes the root
> permission check that check_dependencies() already provides.
> 
> Source _common.sh and call check_dependencies() to drop the duplicate.

Looks good to me, thank you for cleaning this up!

> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>

This patch is applied to damon/next [1] tree.  I will repost it soon (~1 week)
as an mm.git merge request.  So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]

