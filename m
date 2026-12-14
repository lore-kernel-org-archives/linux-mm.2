Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96286606A6AF
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V003svjl
Received: by kanga.kvack.org (Postfix)
	id EB5566B05B7; Sun, 13 Dec 2026 20:16:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8D8D6B05B8; Sun, 13 Dec 2026 20:16:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D56486B05B9; Sun, 13 Dec 2026 20:16:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A58046B05B7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:54 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 362B81A0239
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:54 +0000 (UTC)
X-FDA: 85540824348.15.74E35AA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8CBAA180009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V003svjl;
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211012;
	b=O5Dw0lCnSNFgRqZDBjn7umRRedBd8Rp1JdVUWHqq6LqIsKhdqW4l5i8buk2KEaNZoXPIzg
	siX3lCILBevd2KK6oeVpjti10eOwkYV1Lo0MTdfke4PydQcpXFeVVWa+nReHYhuC5HAYlM
	3XPfQAgDHRk0EUK2+XJlrwLKnMhbw50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211012;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zHKgfjXVVt0ZGlw0qy0MY9YqoBBvWqPMffSZe9bUtmk=;
	b=YSZmIGui1gyrXBhgaFiNBs6/I5E/L3WrJUc3JRQ2EzU1ZG5PhPYvuZiJe/7+tGLOQ9Z5e7
	YU4/BAYu32imwGMKKlSHWAFAvsimERoEcK+/uu6iZWvRWnbAH77HwTz3nKPIANcQhMW24G
	AbDb1nlJ/+ncnkiXksXVOBupABomPqE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V003svjl;
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2669B611A3;
	Mon, 14 Dec 2026 01:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A39C1F0157D;
	Mon, 14 Dec 2026 01:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211011;
	bh=zHKgfjXVVt0ZGlw0qy0MY9YqoBBvWqPMffSZe9bUtmk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=V003svjllOnsv3s5itAXZdJYG9Tu0hGVcvJBLf9hKBUIBA23x/T9Xd964I9Xg2CDW
	 zgrH9ev2xmX6YhCxjf1Cg88nofHK42bAGTob47h25sw/i9AqvSolOpXEllLlj2/oJ6
	 VOTxClpFpbXCd3TLYuD7Nj7OVBXCON+DBuEmpuGqK6Bt99ZUlX0Bybl0FcsXM/3910
	 bjAWv1OsbP2BX27a2WueZPh1IgGzO8sl9qv1sNKuD6Z+yRGgxgy2lmqalIl50jBBmS
	 2UnMQXfwmxvZhRd4yVhaUA+ac/CkkBBZ1UzQJTdCz2L/jAidYvC9S5rT4LbdUkMA41
	 XNJ986WG3ua0A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 15/18] selftests/liveupdate: Test memfds and LUO
 interactions in luo_tmpfs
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
In-Reply-To: <20261123233924.3970932-16-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-16-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099445.2127881.8976962019126702769.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=mUb4onyey6L80w9ZtXsHANJXegvt9W4S8b59Y3xaTb4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N2pTSo3mgb4vpNyCs3/XNejCtE7GlP8b1xc
 RzcjgPwM0WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdgAKCRC7dyhM23N6
 3pHmD/9NxNTTNH0zOXlN23WFOFjiVidA5cCX44wkPGl20DDvKsAI/5kFzzhiawgwO3fr4m69U+c
 Y4qpBBQx0Dr3zdPV8ckXTl+rtAAN+BrFiXkCoHx3OAW9mUapsNz1VhWK1hwtkPivylBfAXlrReq
 g7MVqVLRHAFe1v3IA4N/lzKGSfdS/hrslJsALUKUBH0thMa87cqds+nhXBOOdAFpB8b28RWs8dp
 0A/9vyuWPkZNeK3K+PaE+twgmPRPXRfHFdUIWJ4nscDxwjp7eGhzWb4rbfZj7ftpiuHumltqsqP
 C8M8Gc4H37zoqfNrI+hWm+x1iFPJx+MP7Dnl6y03uCRB9alzxOoa6ybcmWTW0J8lkqGk6YUQPYP
 /tUHzTdfg+8gl47KSOrOtTa0gdqikrTWAwaniJW9VmclEth5ABS6iZLM+f87LFYNf6hhxAhPgnB
 gWwtTo+I6h6q1Tv6eUbUIX36qTpPFXZwe3s0LHqcSfZcvcnDc9iUa+HysWEmn0/u15pecbVXAYw
 2+j24EqTg3qKsZ4BIQoUe2a0uKP+Jwxd1UnambdgE+jwcr7iTeWxs+Mfiv4VZkdEtvDYZW6m0fs
 Gr/8mP6ZYrxu7ADdaJo8KSBER5pOLHngwe56HPw6VR4dgmYprxC5mGWab7e1Lt+3nmu/Ilej3GT
 Ea8RzApJcBPzOoQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8CBAA180009
X-Stat-Signature: ce9xx7sw5z8sxyf7tizs88uk14w3x8df
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797211012-927538
X-HE-Meta: U2FsdGVkX18P9XEQKGakmhcej8KBRorCRY8Kq6lSSnERGUh1nEsbmUDzblXDHDoQfdO91vut2+UBpvSp/PddrFDoDW1npEj3QIPL88Z6UndkQdgzpMrERCbkFTo1/2uqqrYDLVg4rWIR9wMDcmlMP/5zOHpDdDaORJUI9dn5tu2wWnJ+4a9zNPTlYTxdW1KdLNdShcuzuEhADNIkjz9xsV8gdB7cq+uFv0i/A0XgAIuhpjzLGCEJvcWqVAaXUyQmj7l52sbgOcTiXJLe78FsNlDVyI9Asrt7MCUrGWgTs+J3M9DvyJZQn5NWHkHRy3ldtFwgIvGEQ9dz8WSldIraekdDcPgzWeBywpnm6KwofWJEU051LZMdK1VC3xFQF8/PR+ulhbCjOW+bz++NFKWfUl1I+PW8aWwIRNWw1j9ScI5wpnh13lH+mtKTZ7snwysiCiUxG7Uvfdxg6rUbmHtzMCZy2WHmuxHQo7W+eaf3qeIkAvwuXahgp3nWnKXxxZ1XlszamVWARqpdvMdgGUcgkYL0qaOcyPUrCQG+EVCX6wM2rBz0Qv0Wy7L5fZJyu1WYvhQ2WV/H0ongviABtcSZhOwWpjqPpjinz2eqtG+Txuycr0YbNgNvFQTbv40muksx8PG5NtfcBvg8t7oUc8kmQ85yoq5rPwqfsRdZU1s3GLfA42uOzgI6LH3DnV+Q9rQ5K30J8PqTmy06q/Y+auMyZsP0vqzmwZf4qgWSY5YCJm7d49iJvv7k52HS6KVJZceYxMv9EnUobROfp76vlhTLopY2zeFJAcwvu+dux/HCVZBZPe2rMM8WveE6LvXsG82EI3MpRRExZgcYZ7h5UWgUZBfc4P7bR502+L90NIdiWurkPQGhH7jPHDQKy/I2lwy9BaksG3Ku61h/cuFA9aji+QmhyG0dw520GFPj/AGLeuziHg8PHqSGzqcAalzqicduqCWBXUHAv2Z2x8WQbbz
 8wPwbuHp
 PnzWMlQnvnCnxS/ghieqyCxY2bNdCJXP23B7DgxN3oP5/a3v+WjbKKm7eL4m5FyvJXdqbr96Dia0XUcru5Ze25Ddwyj/rqNip6UgDQRT6auJLDsvkZzthYKYxx44SO9UsWnHJ4rjxgZCNDpbbkB5oKPD+/adFjmsxUEAiJ9Q5HfFvB4W3NCXEDag2sqNqAyYmupsBQ6wzQlKrmLBtupL9KpoZFf9u7MahNWj7j8VvVcEcpflUDgJPdXtKLAK+qWAzVpZqnyj4wN82XeNcEbGnyzQ3n535ohkYY2/ET8ITDD+gH7Qe8QDwa3tsc+V7nxOoXVwpaG47g/uNP/5uAIC2P1Q1AQ3CU49HjImjPGkDTMKlHnEbLHwsD3q7MBAs7O3wfUP9BmtOW4tpN3b6F+l1Qd3ihmnuKT0/dQb4bwaNEx/cTNMTeach9q5kiFjfoEC1QUsSzmArI+9aXMnrWh6fSzbOS2W3Bi/sXBHeGk7O8n/CUZ1KJjiA0SMaZUvlJvRChwNBimbCMUWuV4bCR++vFCYSAmcPRS+TUI1A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:20 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs that check that memfds are retrieved as
> memfds, with their seals and file position, and only without a retrieve
> argument, while tmpfs files can only be retrieved with one.
> 
> Also check that invalid retrieve arguments fail and can be retried after
> fixing them. Retrieving a token again fails with -EBUSY with an
> argument, and returns the same open file without one. Files can't be
> retrieved from outgoing sessions. A file that LUO already manages can't
> be the target, whether it is preserved in an outgoing session or was
> already retrieved.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


