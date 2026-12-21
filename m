Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED64A606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 13:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giDBRCuD
Received: by kanga.kvack.org (Postfix)
	id EF9C36B05B0; Mon, 21 Dec 2026 08:10:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED0D86B05B1; Mon, 21 Dec 2026 08:10:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DECE56B05B2; Mon, 21 Dec 2026 08:10:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 895186B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:10:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0822A14155E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:10:55 +0000 (UTC)
X-FDA: 85568025270.24.E9BCAC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5F3F940009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:10:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=giDBRCuD;
	spf=pass (imf27.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797858653;
	b=auunYZ9cAC3hMabf/cj/UMPQGj4KMy7p0hzjpm1ksEWZcfLU1WuemyubpmtTU+REjkylvy
	wm7nBMbDcY02m3kVP/x3chG63rGRTFBe8nezcPzYgV88GS9D4iUQnJDS+rnwObWhrM8d/B
	BlctAfVsVYrdh1xK5z0am3QW3jWBOtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797858653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0QiaDzrEut4NbnXFGj/wIX93BLdfHyrncHdkfGS5ZJ4=;
	b=RO0VJQ0y4hVskvEodba0iqZfbMMhF4ZAUPSOQwTpuTArBnGlW0CEibpVcpb6GD7l7GqOkX
	XzDX7BmfwXfFydwSx9zhud/HwiWCezFrviTfNuMgUxdgk6G+x2ZtnZd8LlhRcRXjRgX3xF
	KOxmCWhXlxWGCVaMEYXmDZjJ3hgVmnM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=giDBRCuD;
	spf=pass (imf27.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4089E4327B;
	Mon, 21 Dec 2026 13:10:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261411F000D9;
	Mon, 21 Dec 2026 13:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858652;
	bh=0QiaDzrEut4NbnXFGj/wIX93BLdfHyrncHdkfGS5ZJ4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=giDBRCuD6mFYjcyEmcxSsWh4sJjfPTMxsEYb4O8YPz4f7+xiajO+jk0KqrqZSX44n
	 X+fgggvN3O/Yw4lg135CL6DgIC+YzHfHt0NJdhY3HTx3xqeGtW3FiGUxRFIyVEdgX5
	 jZcGnlY6UqUvn19cwqVlyPVoB4+9KrbMQGHr37VNpoNxn2b6jNvETgB8bJoQkSSzhN
	 u5geFCFx4GXKZ+a4XZ26TvIzd6Zu39Q2TTNbyeG7ECw/ItquMlahsHBKxjs3FTbFNj
	 Sfx+aSzxhcUVCMUXiWmtCXku9+HpmxOZHp6QymtEsHWTAPPZ2ui0cIwTGrFcycW9zY
	 hTPtkPY2xoH4Q==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>,  Mike Rapoport <rppt@kernel.org>,
  Pratyush Yadav <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,
  Baoquan He <baoquan.he@linux.dev>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  liveupdate@lists.linux.dev,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,
  linux-doc@vger.kernel.org,  linux-kselftest@vger.kernel.org,
  kernel-team@meta.com,  Breno Leitao <leitao@debian.org>,
  sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/8] kho: reclaim the metadata page left reserved
 after kexec
In-Reply-To: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
	(Chris Down's message of "Sun, 20 Dec 2026 13:41:16 -0800")
References: <cover.1797802756.git.chris@chrisdown.name>
	<305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 13:10:47 +0000
Message-ID: <2vxzbj6e6ap4.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5F3F940009
X-Rspam-User:
X-Stat-Signature: hec3zzb1x8gm66b9utmssqdo4shx88c5
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797858653-741176
X-HE-Meta: U2FsdGVkX1+RozOZ2S/324ojiqBIhHV7XTanv7mJs6X6gSK8KDB0JpWmEP7IpKW5tJ1HQiTJDwrvw6dOr2wNc2/8BJmfGJuQ64oV0X/dEvOJ+COaxQ9/TUhv7zC9ECN6OUsxNqX+X1qWuJpAxxoi8az6PSpU7roFAPxPL9X9AZET7TfVQ1mlSaLNXnAarS0e9oPycTi/7Q+FAFvTjyKSH5f2BInk+jjkDpjEv1KCXJQ56rvV+DJ6rLpKdLUTIMokURbNQO2qfrYN/nsKYukKzJ8F36YXflw20myEOmtC2B2ckOfwTqcmlmE07v1c7gI3irqGpcZwOzMBhEhR6BsMJLzL6lmNF5WYqICnffl7iSY5EUSgjASd4W/8VmNkACuJCqAjT/iy+kajvMX+eS6ktEIo5LML2zX9ysNDwSXF89Slq/tZ22Xe572z305c4fJK0TyTHdiRLobGJcSonqoANgYaHV4GZicU21kg8lc3aonMdJcOjImfc1pMhBrZ7Gt1p6hArIz6MrrphImDG+Q3683MVfv2QMqRmxn/KvhVusHekFet1+vLpFwr+yCojBkWQCj1DlV0VHNJU0CJ3cvasvzG4DtaIHlxmn2Xkr5WQMmBFiOKyuhIotYMYjqTCOUzVNKgvRLWcjsLsGTCzJDTGICSDsfHxhVu6svFwOla4iWYpR99KR2GB/CUmfsxF9FtP7HuJEqCNSpTFtEgNTi31YyCrhXA17iUMvBrccDYg+lgeELuc9LY7kldrnFxmUkHZsqRjb/A20Ey4E1edZwqcSVJKQJTwwUzFp3y9zdDXeGXHf4VYtcK2eM8fyJBkFa3FAIBbhemfM6GhxHLzOvy/IvZQ877H6GSkFy7wscAUX+7wHtAT0Y13SBYmWn42JTs3kVk+xLZXTksMINcYlKNRFtdBYvgh6g+GeLiXzML4cJbBaTvzX1NePX8r6ogCwhKa2jpNvzNtph+hvLl1RP
 IXASl8Va
 wMUCf717yxYZcsykq5nwCXl/7xHZh+z6pJxNlSTmMLWDKP7EePCcu5Z3qYiT6uXblxENzdhDw3f9mKBmjhV6bvaAlbdtoDdd6IaIOxxvN7xYIxB25Wcl5l7VyzwfeSSh9CgANMcYXmsRD7uPi8SATcGJb3p3x6dZMjNAxK/YEbplUkuhrebxRfRSuxVazuZKwZt4hG5nAurwb/1B1VLSJ9Wh7uBlZXDrNdVCJSTkuUgLxszM9e8D4XmnuWPWYWS/b1SqSfi/zT4lJuqcCrTA76/QPBM2RU1EWD2oTo75fJHdip5UT0btSYzClAt3JeZI34hY+uuEbMqVvmDCzW/giZ0kxBmcvDUHiFaPqV4T+TrvSVwNVRYZuyb3aeCz0DdSGn+C2mbGHWzFfdbZcZOXN0J5DYl1hLYCwjQ4jarWit7XfPe07XIAbZSEpr8SX6YKLvphy+UTjrP1LSzrJaj/Ba6OGbFxbaOnxcH8N69Xcfo5dl9j8PZzRBZHyaRwnnPfSeomh2UTLui9+7zjwE40T3aCxpCN3+W3YpG0A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20 2026, Chris Down wrote:

> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
>
> Free it with kho_restore_free() once copying is complete.
>
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav

