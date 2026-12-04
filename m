Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B3D8606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 00:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=M97KS192
Received: by kanga.kvack.org (Postfix)
	id 99FFC6B05B2; Thu,  3 Dec 2026 19:09:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 977856B05B3; Thu,  3 Dec 2026 19:09:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88C936B05B4; Thu,  3 Dec 2026 19:09:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 663026B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:09:02 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E888D1201FA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:09:01 +0000 (UTC)
X-FDA: 85504365282.14.1C01926
Received: from outbound.st.icloud.com (st-2002h-snip4-5.eps.apple.com [57.103.78.58])
	by imf03.hostedemail.com (Postfix) with ESMTP id BDE072000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:08:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=amir.fyi header.s=sig1 header.b=M97KS192;
	dmarc=pass (policy=quarantine) header.from=amir.fyi;
	spf=pass (imf03.hostedemail.com: domain of me@amir.fyi designates 57.103.78.58 as permitted sender) smtp.mailfrom=me@amir.fyi
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796342940;
	b=US+0AphqKCzAcOlFiObXgHA9jQ0LA07TrhM1ymzLUptypuzvWQMx0/l2coBF7ohgcXQilm
	by665tp3Y1yaMWIvd99H/cljoUWJ12LVWftThUx0W9D9eVCLAxxqYB3jwp4qwuixT5vx0c
	Gp5hIC8fS8p3MVqnJOIaws/I1xaXJR4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796342940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fn2Jg2EspWp39rxEHgNjFC+hV89aGz+YuJycYbPSg4s=;
	b=i9qYpS3ePsknB7usOolbRsohisTj7boIiQByXmerNFOOA93Vkt6pDuGSUoBGB1/yAaP6ZS
	Wbu/XOKF0BkNNzqjuXBu42i52ZRDSJQT9qe1WBlZMFjdY8i6W4gbyzbbfC0nKygHQE/FEx
	P7xcDPolBBamCMVXnIPjdwCiyocV7kY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=amir.fyi header.s=sig1 header.b=M97KS192;
	dmarc=pass (policy=quarantine) header.from=amir.fyi;
	spf=pass (imf03.hostedemail.com: domain of me@amir.fyi designates 57.103.78.58 as permitted sender) smtp.mailfrom=me@amir.fyi
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPS id B26F91800554;
	Fri, 04 Dec 2026 00:08:56 +0000 (UTC)
X-ICL-RepId: 01a23e61-f447-7adb-9292-3951bd2d8fdc
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amir.fyi; s=sig1; t=1796342938; x=1827878938; bh=Fn2Jg2EspWp39rxEHgNjFC+hV89aGz+YuJycYbPSg4s=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=M97KS192JNx+HfId3BvtSyuYjnv4+6muW5bM8d5+6k/Qg8mKySEFbfzj735Wt9zXtxVmw/5nNhrPDeGZxeUrbMMJBnKd/cALwHp9iWi+Wr1Jdh30uaG0AKdTA0xd8qrCesHB+XpI/LWzBfvj5lmydB1TwIYyFMEf5kEAyVEvA8rKvPUW8R8nO4EWTbUDdMFqe4HJV19uSpt/ToDBptLmA3JCP9UdAm4IU7vxEUG+ohzeUWKkwTJwtF9LAfbqKZQelYU0UymVyaqFVgj7TIpTcOMfJmpS9qKNVfQvvFLUHIRjl/xAPxzLGjLdoxhgXXJ6XT/yRWizhc5EfcMmFuCDsw==
mail-alias-created-date: 1772325270256
Received: from archlinux.geep-firefighter.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPSA id BFE8018001BC;
	Fri, 04 Dec 2026 00:08:54 +0000 (UTC)
From: Amir Hosseini <me@amir.fyi>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Muchun Song <muchun.song@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
	netdev@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node hosts
Date: Fri,  4 Dec 2026 00:08:24 +0000
Message-ID: <20261204000826.102565-1-me@amir.fyi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=dYcVTnXe c=1 sm=1 tr=0 ts=6b120499
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=VVJ28YZw67JHBSQwrKnE:22 a=9R54UkLUAAAA:8
 a=em1xEMzb0H0jgeBpBAEA:9 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: KarUvSQKWMhvmhdD6QnnrEBDnGUA1b5W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX6Pk4/K/+9iom
 Z2XvznuWqzH16eo0uFiTBkfGJLnpe71+BBdmyTbrDQlf+hRi+ru16kP800rv2Wmrcf53HZYilLb
 Exb8dRuiFo39ZnO2sDAQRca5KC3DIRdCKcbCbpL2UArrikAqDUqdmAZmoK6PUziG7TQTPpO/K5W
 jXpN6pnQskzuHD1wwoXmbpEFBK8ARXHfv7uQ3oqx3dMnmJjpG1MW9+pOaFydChP7v6gUrlSKBbe
 XupQ5a9xnbgxbe9asfeJA1mAGIkOlsQI6mEk6rMB3+YK9UJKeLCBl3aqcg8A0x6RfhdKCj22GKL
 2rn4KREEfKK5jUacA39dvBf3JkeGBudZi+LIqD3GUcBi++ZQMn0FWRMpdtQuak=
X-Proofpoint-GUID: KarUvSQKWMhvmhdD6QnnrEBDnGUA1b5W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX1YkXd02PAcO+
 +FHDvqSXBNfgoKw0ZA/9FYfWu8yKNS35HEcHaKM7pK+P5/MMwuoUoLfofSrE1B4QF1MJB6guWlL
 ErovHB6hg+yz5ki2gix1LhD6hDjxNDo=
X-JNJ: AAAAAAAB2eOBKeR5QF/z3EgJuLG5B6NzEzjUqOpT1220KRMYVBq6ZA4RU/MjKJxrZjDwwx
 psV4KA5n7DhlNK1ccUmWzwDVUoi0LaqK3dataM2VklMD9J4WEirJF+yJtzNOrlSXhWtnmD
 wWRXctE8m3I2q75e4hksBkIiNZDZP/Vgif891Z9t6EafO7xLytvwCQBxfcWBTij9GXCLoA
 9dbYS/uM9QoTT+i+bI8aYKzojIhsM140fhBN+6bZBcWYIvzRBO+ENz96MweJveEpC/RxF+
 RqjosQ2gTYza6vCtoUdWk7LtPE5ifXG7Qhm6hP1qw3TBH3T8ZT08LojjGqk5+JXBVnBsDq
 yE9boQn8vZzkWwhy/4Ho4CDQhP2bsnF/t2/7Xze1fULq1lZukCCk5mcb4ag1kV8Kfrz9g8
 EMYzQxVUfNtF5V9vPFifoCioJO+RJgv7gkxxH8T9/4G6cM6+nnPw+5Y8J8TJT6FZeFYOC6
 uikc07rVTmKkbLA4uHq0nLIK1gEeiXfqlW3HnYrs+/6WoBVNueXay9jimHZs2edYK5rPDs
 fEe+9vdcUVQQCTT9aEmY/FAAFbCV1wi++4CSpl7uNbA1KQ8FgYd2acoFrMb6NVEBYcIGmT
 SEnbnFuNG5IuSkDNX932xY47mLTnxSlx1FrOs8FRWpt6UE/U/zetXjHl1wKA9WTHke1Jf9
 dkKQIb5r76FCgTZiST7wrrSlcmIO640UkYz2vKEMl8DUEJtSwVgOXfsi1/LSMe7z8PgD0G
 qDfGU2N8u0EZ4nmfywRXJtKrf406WTMwdorK2vbwU9cf+5Eq+Hp087uyvs5dNtfJ6cc/Ef
 NvKCLZ18gj7Y9IP+TyuNOh5UKqL3m6LRcdWlkGpKvLSb9x+2aYzToU7KGlJuZyrLszlQsT
 2PAuJbOcPRUUKbzBCeTSeDR7QLT7/CELyMcQluPCokw45LmsQWITL4P155BLzhafIcujE/
 epsZCOs7RVMfkysZr+vT5G4xDL02Wn1mczCK9sn1TQiYXNLMm5Foq/hc4LwvWnWFoB16Te
 EXZCEb2HI/EUlnJInuIHO5/v3h80sj1lzKZNRkA/d4vpzu18JFldfAYaHClcXtoA7cy16j
 AmxsQfd//Ro/ZjLnvArLnORsUfPs9Jn87mPpeZm/B9WRDROLgNXY4IKgQp1V99eiXTqthm
 fEFIW/7V1SNfDvG8zash7dqW7U827ou6fGoQzJg2xDV2BBgDuVtLDvnAVCKhgtIR0KKcib
 mZQb38YYKJoOqETdgxjUM1jRlOUwY+UcbHZxbz9rJPIPelafqnmH3BKalm4Wg9FRoOzIfO
 vlVDFkXnh/B/RCwluegZhPK8F2yPt2ml+ZNOVkLwel56ac
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: txftqnwhmmsbnyq3rw54t9u9ksf94wzh
X-Rspamd-Queue-Id: BDE072000E
X-HE-Tag: 1796342939-99328
X-HE-Meta: U2FsdGVkX18B/KBPIWfPoIiBoJxEicY7Qh2tc29r6Hd6RmHAdOiqDjxVPlLgV+NtEn6hDxsOa8+0wLqPE5RmFjirRyG370pJx5vL7Yn2LoZQYJMTt7OdDfSCO6b0jWg8xGJUBDhUUX6olddIaU38yKwX1L/P86LziX5Ay/ZNTymoo5+HlWqc2VM58XKAaqztEnh8G42g8wihfm5lSCVmcaIm1iOlNUoSgtGkxvLMpi3OBF4X6T5ygzYOeevaU2cGCyNuTEDXdvZBH9vcF/eXX1QufJKpbOzlju2UGbIT6X0NjadEcrqANvql8A+K0cxboEbtMcLLXGga4mYxmJZCp3zJNVr7zf3zFeh5YLszUJKWhOKN/52QeAxvM8S94rVVoecqE1yUV2qt09JpRUquojuFQ37MG9M83sDpjyAbsE5Oo0gVS/fFlKfMlnMM9zxOxFFqSiwt7WJv5KJDjy0nxoAFhxKT4+uMi9XydVSCNA6gOcOf/Hxw6578EBAZJ0eruTnNehGx/UkgE3hPqNGG0FzR87a8kq7XZHrcK1omh916G2mlqavjm0bLFatZPGDb0t5dvT3C1f2P7c0rMtJpTjN7wO4fDrkhdsNpN2YE5ufQP6H8U3ZudmgokxNm8GQuduG47OA92glVrVcC+5FgaCMzd9NtuTEiyLwWIwRMyfM7XD4LjRSWU++mwlffRSt0OftIlMh8e0rzwzuHoZFv8hbVoRg0qY8l0wPHOHd1TmE/7ys55wZ/lXD0UU2qATIi5Z/m35Pp/h2bE74l2jRFl9r0OHAC1PguSH7532WL7WS6Fufd0M/YGlos3TSzgycPMuRv+BQvW2uPKuYny1rZfXJdPGZFYdJJIoVBZYXJA1ZSFX++KL2NFu1BucYey2g4k7AQOmxulE+HOkJc6j9frWmrPgVleBhX804DQrj4fIxnbSwcI8XK4uVLfk+DjQ41nql1+DCSV6dIMytPhth
 NCvbiGrO
 TZv/n/bSWd/BKVf8WslOd1U2cBm1ETMw+Cyde+3Kw5edITrzWJeUewKWB1b+/qCSRyGHsbGyq12cQFbk7jtn+hnnsRgX96stnRzlFy6Waj3KTeRpE95u/WMBaKmGT6d4Wd+40uKsyJu4kol5VRdFRI/ZADOabpaIKcK8u8Gh0KYbEdX/mTrXFzDY+3d4OsvEWd2uv+EutZ7QumiqvaK+St+5YsOb8D0+W6bPgXrYkCAoi3E3jXdXAa4y0mDx/3K0lJ5iM1QkSOUyqKd+t3HmlKBNfK++kthyVcXFLfuM5QU5u9ZQoo3LW25VmHDc/islkx+EtX7ZrbPpkYxdKplmmz8cCPZ8iQT+Qinof9BIILvD9hSs0VYZ3RbNOWMDkg3YS1NoS7UmZphH1h7BypxJcadBgQGzsTlpl6csJ3NxnDzMDTTvCQwTWaXYZLgguZx0s+J6NcPMiLcS6W1U4zVt6wwKB1/QT782k6kqaQ6vy4/J/ffvVuQY97mXQMOBLO51T2uQJe3D/DNp5Pn7tAtZxam2EkfjrqtZcOmF0028f8g9A6KOiVfLiU0rU6gEGYliSrkoXboORZlpLXbOJQ7WlFuIaoQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

About the netdev AI review [1]:

"NUMA hosts lose nothing" only holds since a06157804399 (v6.19). On
stable trees up to 6.18 the table will usually come from kmalloc, on
one node, instead of being spread across nodes. They still need the
fix though. I can say this in a v3 if you want.

The INT_MAX point is right too. If CONFIG_INET_TABLE_PERTURB_ORDER is
29 or more (EXPERT only, default 16), the table is 2GB or more. Today
vmalloc can still allocate that. With this patch it panics at boot. I
doubt anyone uses it, but I can add a range to the Kconfig entry in a
separate patch.

Btw, I missed that the netdev docs ask fixes to say how the bug was
found. I hit this while testing Brendan Jackman's ASI series, where
this boot allocation often can't get a 256KB block. On mainline I
could only trigger it with fail_page_alloc.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi

Thanks,
Amir

