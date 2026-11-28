Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BED24606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O6ttJb2T
Received: by kanga.kvack.org (Postfix)
	id DB7116B05B1; Sat, 28 Nov 2026 18:39:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D681C6B05B2; Sat, 28 Nov 2026 18:39:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA43A6B05B3; Sat, 28 Nov 2026 18:39:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A80416B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:39:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A49F5A838B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:39:42 +0000 (UTC)
X-FDA: 85486147404.22.D6325E5
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	by imf17.hostedemail.com (Postfix) with ESMTP id 063D540008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:39:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=O6ttJb2T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.63 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795909180;
	b=8Wowyw8mj8y4JwjNm6gqng4Xihh2hu1K+eTk1IoBKZULHJoMlDtXX15Xj4N7szGopRd24b
	lfIEAB0bVHkRzU9TH7GAxk5ZfaLrAKmuABT6vjF7k5WFvM3RSvnthqt7lyQOiPimdgzYya
	COB5L/VO5lDa7kAsT4to2y8J/GkhBz8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795909180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LFPoZvXNPoxh0tLDuwkiY1ktu77tv3He5ewnJGJxN6E=;
	b=KIOLGu1d9jpr6wQx3eRHf2hFhsfzaa87+R/++rPZs2prQ6VACFWFpjPeTBNMgT5GWXdFQ7
	I2AJrE8WRwh0ACqLYAWJly+GPkKLxc+q1YyYMTnlaZIZLw3jv6V7bE09ScNyiJ7WithNuO
	9ivdKBcF5IMfwq+fJutcnnd90UmZz8U=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=O6ttJb2T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.63 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=aRZXBTTmpzDOhrQ6Op5lm/+x+oqvei6kYDeT7cwvV3o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909177; v=1; x=1796513977;
 b=O6ttJb2TT45uCjHVEk91k072lwSifXB29svSwDG59kQdDw3VvEMNeKdk/IQLGTZnYZBZ8nWq
 k+17gPZD6OPaq9afO92/s4EyUTWc3tAGb2Bbt9Most6VtlYmYZ3dpmJjZA+QTjxLxiO/r/0x7e+
 l5oHbtPi2BYOXWOvO0olLMg4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 77b6fc151041e982;
	Sat, 28 Nov 2026 23:39:37 +0000
X-Mizu-Trace-ID: 77b6fc151041e982
X-Migadu-Flow: FLOW_OUT
Message-ID: <2913d329-5c12-4643-9463-aea18aa44722@linux.dev>
Date: Sun, 29 Nov 2026 07:39:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 24/27] selftests/damon/sysfs.sh: add basic tests for
 admin/reports/
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-25-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-25-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 063D540008
X-Rspam-User:
X-Stat-Signature: mwjmkscpztffab9fnopf49xqysr1hoz6
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795909178-921672
X-HE-Meta: U2FsdGVkX1+FfART9u2Krii5y3p5VSEJpqFgo8KOaYRMMi+8pTBJkj/e0dTS614+b+Jy0Ywu5W6UNGxyyJz8A9NmDZt4/3bYMqx2Wt+X/WbR6/nrgmWHbxcyLLF67+x7YWwew2TTs+eGr7AfiHqjnzfgCBx0kMm63dz79G0ZOzL+zrDpsjyyS50X7z+RY9Vf9okn9zQPtVD9SAIF+ynqR9yurQlaK1cxeSZtC2tdlk6haKTnGLEBqaZD3VKeZEjtoVjKrOGHUPzrAx5V4srUSenpUMEAlhE6UPRTfTtIPoKl3K8mUt9c+8o+78L2r7QrTBeM8KIGPy/BLzO3rfnoNt4CSlMhBBBxiCoEb0JQKcDUsxqQyJ/1Tk4OorykPFMIHJwi1CWMg1fDChuh/lFnXnHIDy2dZozl6ZYjjkoJsA9CqSjk7d/tubQm3HWBqI6JFnOx07xluBvyiIFe5ZWL4j9xGFiZCfVFTY3E5KTQRmLqO4uqOsL+Jy0utJ2W5Bage+H5zsCRekorfU5UL45cKOpeVGDte/BnqMZj/2ONlRo07rugxeQTB0NVuPsh5qYj7dU11H3l05RqbvVfQ+8JhitAb4UIgxZ1Xio2D4UacgchrzJbvOE8b8hGx0F/J4PL0mZtEkocE7CvR+Hp7SFJffkZ0+7sVq4goW/ZvwRfX5GQm9C4lVyGmqqnPMmq08ZgFiajXGX+3p12qrbO+cMR629zi6Hu3KiMWMSG38E01DYuCyW44ah5t8bUrUiBL22mV4YXGfRpdYqkM6SV3qE/BhCxtjJf79VgBAo8/21McuIxQUNz6aFlrNAhKuoOwL1ruQY2q0R/AM67GQovhCerXtzwIsP5wuzoduag2ktlotyLI+m94dAD3OPPok5TQjGa8h5zKybE4GBqNrXzrcLceWBdB/dvQZtZgxnNg8PbluIuCHsXt52DrULT+SuGCbqwVZK7kWNOcG9BTiC7cD0
 G0IMlLKh
 Zzu9F+odFUZqmCG8HoAgWwe/S0hHO1amaqaujooXfS9nfV3UxoPhS5BR07b96IVmo1hFB8qmnrnra0jEqtN3B5mmWYzWZ0RtzOrH9g8tCFJKHZCCpGnSGdeAjSvcNNICY0HzH+pcDvi60E7r9ws4X3TS7HbdqEP+1z2IovpUxEhXgNK8gf/arZykCVcBtnO3lSxLiXPKGxQkFACZ0K/yKf2tphIleh59P/mOJG8i7NtrRQx7bchmyv9OamVAnlr3X5YrhhgMTEN1xyrTl3+09lkkjkWiXSRo2wTiM6W5zJhsdiIZig42VGsJQpONWcoY36YloQ1Bgglg67enn+/Zd1Yr1ChdXtbzKZUXKaMgyqFUB4L6vALvYEkWXgWUlcgLCfeh8vhTCnf194BttM2E5a8u6arIkUHUlsdm+wm3XHmdQEVvaIGFwJ8Xw9DZ2bpr9a68Ey7zWkpOp2eMbaB6GXizlAQrswANf/MMywcXSz2UbAz9XhcfE1XRaWDDXC5n0zJmzgvPthNXtu1Hwg1AC94cSSXU8VbumbxlqDwOs6/C9/rT+7pEHcvthJJU1XzRVFUEDi3VzYioXa2L1epa0NgjFGvmJ+Xjq28Q5u0Y1SjAnhdQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On 2026/11/24 23:36, SJ Park wrote:
> Update sysfs.sh DAMON selftest to cover basic file operations for the
> sysfs files under the admin/reports/ directory.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Gave the sysfs.sh selftest a run on a riscv VM with this applied, and
it passed.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

