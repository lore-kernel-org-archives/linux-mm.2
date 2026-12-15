Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 863C9606A681
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSGk6UmT
Received: by kanga.kvack.org (Postfix)
	id 8EA176B05B4; Tue, 15 Dec 2026 06:48:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BFEA6B05B6; Tue, 15 Dec 2026 06:48:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D54B6B05B7; Tue, 15 Dec 2026 06:48:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 356166B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:48:41 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 912DA1606A7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:48:40 +0000 (UTC)
X-FDA: 85546045200.30.AC4ABEE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id B2428120013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:48:38 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HSGk6UmT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335318;
	b=3pf3StjFS51Nv4p9UOllHgbj49MgYamf0Fqcyq8ZHM5k9L3g/3tggxBglRbi37p5VMedut
	BiSHKaUEN5qkY+CWyJ7nuFIuxm44xqFGNA2DkHo4WIKHo9D1jy6QiRbunyojmsIZs6+pJI
	gt5NdOwL0TrUP0tSfMcc0fBEH3GH4V0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335318;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=h1HS8w0t1DlEWZmnejnfVWmD34VYAApE/4/L3cKvx+g=;
	b=l9V2cQjaR5y0z10jPbBFD1usaDrkixZWlK/cRhVGO6b42Lk8X84oTQRqSevbZvfyXrdKZ+
	HsUUpPTNG9Xup+72AWCMrR/MQTGpGJJP9aDM0yoh2Pxs91+yoY9fF9thVHBYTTwonPnL6D
	ftWpuRD8C9aNdaB10HBU6dw1HjhTHF4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HSGk6UmT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB01843ECF;
	Tue, 15 Dec 2026 11:48:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9B61F00936;
	Tue, 15 Dec 2026 11:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335317;
	bh=h1HS8w0t1DlEWZmnejnfVWmD34VYAApE/4/L3cKvx+g=;
	h=From:Subject:Date:To:Cc;
	b=HSGk6UmT7+NO4KXlJ28K3xHa3qNTe73hb+5rB6O0kt7TkBEw3TL3isU3jParbLbsc
	 CY94Z67vkC8eMNOA2YEifqPikwPE9q624xH1Wc2xMP5E0ZOX1/SiXI+WueuIMe0DlK
	 aRiD83DZG7BHunXO1GKfkhhbUqCRmlvFA4NmCanzgUawbAEkHEl5MfV0dUUJvlKup1
	 Vx1zhDM9urBnKJLnMSVRLZnDMelONh1RrWSjazTBSyA0M1W+QsFZXeU2flfahERB/I
	 XvPGnmtRwV+cIwhTyIML2ZfAMtgcK7Bc7H8rUFzCEPHkKBHccnXQpJp44mYeYqEspZ
	 Bn1JN5QDKbPpw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Subject: [PATCH v24 0/5] rust: add `Ownable` trait and `Owned` type
Date: Tue, 15 Dec 2026 12:22:04 +0100
Message-Id: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANwiIWsC/2XRzU7DMAwH8FeZcqbIdpovTrwH4tB8bRGoGy2bQ
 NPeHXcH2izHOPr97ThXMaeppFm87K5iSpcyl+PIB+qfdiIchnGfuhK5IAhIgQTVncfydU7dlHJ
 HLoeojcouOcHgxMXyc097e+fzoczfx+n3Hn7BfikvORoI+m0O33XQoQmeXPJD8P71I01j+nw+T
 nuxJF1QbTRBrRVr62SKVnvQIbRab/VDb806EA45eEQbZavNqvXj5Ia18X2QkZwE71ptN5pUrS3
 rPoH2yjode9Nqt9W61o41100YrI055kYTrNo+vJuXyL0dGKm0IbRtb8JVO6x3Tsg6WUnKSCN5t
 FbTv0bEenKi5b/5ykmOAB1bLVdN4Gotl94wDNmkGNCrSt9utz8Icmm+1gIAAA==
X-Change-ID: 20250305-unique-ref-29fcd675f9e9
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>, 
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Igor Korotin <igor.korotin@linux.dev>, Viresh Kumar <vireshk@kernel.org>, 
 Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Dave Jiang <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Markus Probst <markus.probst@posteo.de>, Ira Weiny <iweiny@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, 
 Oliver Mangold <oliver.mangold@pm.me>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 =?utf-8?q?Beno=C3=AEt_du_Garreau?= <benoit@dugarreau.fr>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, driver-core@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-serial@vger.kernel.org, Asahi Lina <lina+kernel@asahilina.net>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Igor Korotin <igor.korotin@linux.dev>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=15323;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=EW83F3eyar0Z0CuRWiCG5yPjl4xAvOiaSyqzwnf/K18=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLnhfAdqyHZaNrbrUSq/4o0fZLolhebyObmF
 dBiyvD4D1KJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi5wAKCRD6UCkIqsW9
 0FjBD/4o9JCUTns5pJTSPOA0BaayMGPYR0ImxvGqNWGrARqHRWDXeuyxv5I1PSojwVoxbuwG/BL
 DTbGNH6xlti3DStHyLrUXXIrJMkAuJq8DTcRzWQBxE/UTv15bRt+lM5vLdCPzi8KfmPDdoydJca
 m865kMDaXRuV8vj4kf8fwFK2E4ovIYN9RgGDb9eKNw8dZpWo4+nwfbbCEk1VeZqPpzkRcpZ4AUJ
 7O/JID+Mh0n1n29MsAiCdeg3r0z2A94a6BEfaanZlQBjJWpILkP1uYg7b6wHeGiPr0rq335oT9c
 SuKJM8agb3f3yRynyiFB85VtQCWTdutfh6r17ElviKO2iXi5kQA7AOoNTjdbGEgoYnZAOt8NG/k
 qsF6P+jUSwwSrRYoA/Q3AFN9JjoV0EE8OLknbS+sCOMliVT5PH4g1R3l6niED2AvJ+ZClwY9W3S
 vDdBX+q33QhUc6bNWcE6zEA1+9gYWhMZEk3iRO4ur1ZQ3OnRMtPkrgKiEeImuzk/GdWQfDjqyAx
 uxVz2nbQbROVsvUITBQ6kPb1UJgcDa8seWm0D/wF9MdmLOHXgfrR7E+3k+7cU6DfGDr4bzrAtgF
 qqWNRZeQb6bnrmUAwX48QSZN4pLiXNdsvlDLAyR0c/Go6MSoJsNaw0ffMMvobuo4E9jIT9SiLIg
 C0qb6o44diJRZ6Q==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: cwk6jdzgtgcnj41bdd7c5jb1oa55swgx
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B2428120013
X-Rspamd-Server: rspam07
X-HE-Tag: 1797335318-36842
X-HE-Meta: U2FsdGVkX18N/IhE21R0UfPf0Sg0f44UMEDI0GgACrXNfouLMyOaX5WHLTd7RdyX2AfW1O6MWZV8FQQTcfcZyxEiudE+ow9iuB31+GliXzv3wuZbwUJTDqkx4nw6gs2uSX/7BFfp8BQ1WoHHIwbeJVRi+MblE3yJxwaFZYSNpbY6jTLUqCXBwLHaEFSnjK3vUfbIcO6Dq4XqrsRZv4xEZomjrNkiaYjLuS8CZjlEUI1tdOFIcuw9iscWmt2EAqwoNS0zeIkBR9kYcWQBbwUurAjMJgf5YuuChjpzNv9GRnJaQChhygA19shbude6X1Aw9+CX53Fz1lj7tZZ8u2LCIgicTqBQgZEzDnpIuuBzf489m2MBziD84CKK2XeOpYqAgiXurpQ4QPogoqMN5sZCNUFq+a2jAb32xu9Tx6p5CPsGRBAAg0YA1YZxUOf33s+/CoRMO+VNuWtDkqFhIoatXU73svjcZeJwDfq5Agd2VchHV/poxtdkLQ9M1Diwao1TIBUb8pMeUqq+VjnZM6ATEjYIXQxPGd8wajs6fDuPWWeANUGCgRFiHQYnkLT92LffSBsJrwPJbgC7eozPspNveVAh7b2QYB7fA6dJEFaVj0RDDpPtUTvheMcFbBjSOsNsy+CjKt5FlnMX6LB2Xj98Z7loG66Q4OsMTiSHRjf6hi/WA0pCB22TP5/S031fGo2j+q5fpfwiX6Rcgv6RQf2GmpczIs6PQh/H4OLIE6reJavhrABNCXsFj2y2SoqS81YT34K65u/i0BSjD234oyP6Lz7+AxFbCmob4/Qu6gA7UvZjwc7FfA0GExFCm7139KKh/LuJC2rJ22IeO0bz/TTF8N8pdx8Zhh72bLTzWYfbgMsZHyju4a9kX6/xyzEss7EUn8PJ8Fxnn3tkQqGyVXi6f4zvS9JQsPbMDa8wBM+aBFpes8KMD6f7KxX3YwZvl9MF+Q3DvteHEJzsRvA/0Sk
 qcSuFPQl
 QGtnPWaXH/X2gHkdO6kC+UgNpgH4hPsXn7rBMBsqmuvY85har2nNeaMuhY7NVHigM9UffX62Yxp3oKaXy9Ti0g7dTv9o0ov11DlCeyKng8cwSqddz3LwukGp1BI+WZcgEfUZ5clIzBAfDT21A2fSmCrR2sUZwxOzSF3UCL/RvId7Z7kKuWFYZaBvf9YdoDxNEfMvNmUEHcDCgMFqFKm8TRCZFQKsauMLBCJ2nNd9oIrwy2mox7JGacymKqgRaut6kvlV76TUaKMCZI1blp3gRpFvGP+84f/s2Cmqy6pZI8qIYr8rfZIka4/5cWo2giX4nhn+Of/Wnt0IL6xlXZKu/1KCUdAnxOS7cEsEBldHJdjcY9PJ2dgq4C44YLzxkvMsGYuxxN4vTesh/kjzFsSJwfR49EgoUt/AZVZ8IbWPfSBOv3KEOFACvRxyPVfpeCoLP+SoOZXuB+NNNnE3aEV49GqW4LNbH/5+2pVEraZkVKO141oe68TGcSqOlCUsW6hiTwLUqWUaFiwMxKswhA/jjSdQeNqMuMhCBJJ30g2Q02nZlqyEbdgPmzjoHHvkk0CnkbOEZFKlUg3gmbsxB+uDRQcCIQzwsFTIk8/yU7e7lW6LBVuXsGaiJUixGTkW5FrOjjeqIkPgrliamXWSV61bJ+yhAQVlud8kP/WrQEkAyHOt3QsqzdoQ1rvpBwHMIo9wZIHao7pHtef1G3Qrk7vSPhniBehJ8iU0Bdl6rjn3pG5bPQgZp/t0ng+GrMVHhVPYI9fjCKZDToFwwD1am9YoUWPNSyQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new trait `Ownable` and type `Owned` for types that specify their
own way of performing allocation and destruction. This is useful for
types from the C side.

At most one `Owned<T>` exists for an object at any time. The type `T`
decides whether other references to the object, such as an `ARef<T>`,
may exist together with the `Owned<T>`.

Implement `ForeignOwnable` for `Owned`.

Split the `RefCounted` trait out of `AlwaysRefCounted`, so that a type
can be used with `ARef` without allowing the `&T` -> `ARef<T>`
conversion. Make `RefCounted::inc_ref()` unsafe, as a `&T` no longer
proves that the reference count may be incremented.

Add the traits `OwnableIntoShared` and `OwnableTryFromShared` that allow
conversion between `Owned` and `ARef`. This is analogous to conversion
between `UniqueArc` and `Arc`. The two conversions are provided by
separate traits, as some types cannot become unique again after having
been shared.

Patches 1-3 implement `Ownable` and can be merged on their own.

Patch 4 splits the `RefCounted` trait out of `AlwaysRefCounted` and makes
`RefCounted::inc_ref()` unsafe.

Patch 5 adds `Owned` <-> `ARef` interop via `OwnableIntoShared` and
`OwnableTryFromShared`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v24:
- Make `RefCounted::inc_ref()` unsafe. A `&T` can be obtained from an
  `Owned<T>`, so it does not prove that the reference count may be
  incremented (Sashiko).
- Require callers of `ARef::from_raw()` to ensure that the type allows an
  `ARef<T>` to exist for the object, in particular together with an
  `Owned<T>` (Sashiko).
- Relax the requirement on implementers of `RefCounted` that all instances
  are reference counted. An instance has to be reference counted when the
  safety requirements of `inc_ref()` are satisfied for it (Sashiko).
- Do not re-export `AlwaysRefCounted` and `RefCounted` from `kernel::types`
  (Sashiko).
- Update documentation that still referred to `AlwaysRefCounted` only
  (Sashiko).
- Count the allocations in the `Ownable` example with an `Atomic<usize>`
  rather than a `GlobalLock` (Sashiko).
- Fix grammar and punctuation in documentation and comments, and remove
  unused hidden imports from the examples.
- Keep the trailing empty comment on the imports in `aref.rs`.
- Reword the commit message of the `OwnableIntoShared` patch.
- Start the subjects of patches 2 and 5 with a lowercase letter after the
  prefix.
- Link to v23: https://msgid.link/20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org

Changes in v23:
- Merge the imports added by the `OwnableIntoShared` patch into the
  existing import blocks (Sashiko).
- Reword the commit message of the `RefCounted` rename patch.
- Link to v22: https://msgid.link/20261116-unique-ref-v22-0-12029383206d@kernel.org

Changes in v22:
- Rebase on v7.4-rc2.
- Split `OwnableRefCounted` into `OwnableIntoShared` and
  `OwnableTryFromShared`, so that a type can provide one conversion
  without the other (Alice).
- Rework the safety requirements of `Ownable` and `Owned`. An `Owned<T>`
  is now unique among `Owned<T>` handles, and `T` decides whether other
  references may exist together with it. Document this in a new "Access
  model" section on `Ownable` (Alice).
- Allow `AlwaysRefCounted` to be implemented together with `Ownable` for
  types that allow an `ARef<T>` to exist together with an `Owned<T>`
  (Alice).
- Justify `AlwaysRefCounted` implementations by all instances of the type
  being reference counted, rather than by the type not implementing
  `Ownable` (Alice, Gary).
- Update the safety comments of the `ForeignOwnable` implementation for
  `Owned` and the conversion trait documentation for the reworked
  invariants.
- Split `RefCounted` out of `AlwaysRefCounted` for the fwctl and serdev
  `Device` types (Sashiko).
- Split `RefCounted` out of `AlwaysRefCounted` for `Fence`, which is new
  in v7.4-rc1.
- Relax the `ForeignOwnable` implementation for `ARef<T>` to require
  `T: RefCounted` rather than `T: AlwaysRefCounted` (Sashiko).
- Move the documentation updates for `Ownable` and `Owned` from the
  `OwnableRefCounted` patch to the patch that adds the types (Alice).
- Remove the empty line after the hidden imports in the examples (Alice).
- Document the type invariant of `Foo` in the `Ownable` example.
- Drop Reviewed-by tags from the patches adding `Ownable`/`Owned` and
  `ForeignOwnable` for `Owned`, and from the `RefCounted` rename patch,
  as their safety requirements changed.
- Move `Page` changes to their own series to be submitted separately.
- Drop the patch adding SAFETY documentation for the `ARef` example, it
  will be submitted separately.
- Link to v21: https://msgid.link/20260910-unique-ref-v21-0-e83257373062@kernel.org

Changes in v21:
- Require callers of `Owned::from_raw()` to treat the pointee as
  pinned (Sashiko).
- Import `Page` directly in `allocator.rs` instead of using the
  `page::Page` path (Danilo).
- Update DRM GPUVM for the `RefCounted`/`AlwaysRefCounted` split
  (Sashiko).
- Rework the SAFETY comments in the `ARef::into_raw` doctest to
  justify the correct obligations (Sashiko).
- Use `sync::Refcount` in the `OwnableRefCounted` example (Gary,
  Danilo).
- Add a link to the SAFETY TODO tracking issue to the `ARef` example
  patch (Miguel).
- Convert `Page` to `AlwaysRefCounted` backed by `get_page()` and
  `put_page()` instead of `Ownable`, and return `ARef<Page>` from
  `Page::alloc_page()` (Alice).
- Update Rust Binder to store `ARef<Page>` instead of `Owned<Page>`
  (Alice).
- Add `ExclusivePage` as the in-tree `Owned` user, without
  `Deref<Target = Page>` as that would break its aliasing invariant.
  The type was previously posted as `SafePage` and is renamed here
  (Alice).
- Reorder the series to keep the `Page` patches together at the end.
- Link to v20: https://msgid.link/20260824-unique-ref-v20-0-490735672187@kernel.org

Changes in v20:
- Fix a few copy/paste errors in safety comments (Sashiko).
- Use `self.page.get()` rather than `Opaque::cast_into` (Alice).
- Add a space between generics in a comment (Sashiko).
- Change a safety comment to reference Box rather than KBox (Sashiko).
- Link to v19: https://msgid.link/20260626-unique-ref-v19-0-2607ca88dfdf@kernel.org

Changes in v19:
- Update `workqueue.rs` and the `aref` module docs to use `RefCounted` instead of `AlwaysRefCounted` (Sashiko).
- Remove the default `OwnableRefCounted::into_shared` implementation to keep the trait safe (Sashiko).
- Fix the `ARef<Self>` rustdoc link (Sashiko).
- Reuse `Owned::into_raw`/`from_raw` in the `ForeignOwnable` implementation (Gary).
- Link to v18: https://msgid.link/20260625-unique-ref-v18-0-4e06b5896d47@kernel.org

Changes in v18:
- Rebase on `rust-next` (2026-06-24).
- Drop the `'static` bound on `ForeignOwnable for Owned` (Gary).
- Make `Ownable::release` take a raw pointer instead of `&mut self` (Alice, Sashiko).
- Drop `types::ARef` re-export (Alice).
- Drop unneeded `#[repr(transparent)]` on `Owned` (Gary).
- Fix `FOREIGN_ALIGN` for `Owned` to report the pointee alignment (Sashiko).
- Remove `BorrowedPage`; use `&Page` directly (Alice).
- Update Rust Binder for the `Owned<Page>` conversion (Alice).
- Update `pwm.rs` for the `RefCounted`/`AlwaysRefCounted` split (Sashiko).
- Fix documentation nits: missing `// INVARIANT:` comments, stale `Page` docs, and a stray `mut` (Sashiko).
- Expand the `use` statements touched by the rename patch to the multi-line style (Onur).
- Link to v17: https://msgid.link/20260604-unique-ref-v17-0-7b4c3d2930b9@kernel.org

Changes in v17:
- Rebase on v7.1-rc2.
- Reorder patches so that `Ownable` can merge without `OwnableRefCounted` (Alice).
- Add `#[inline]` directives to short functions added by the series (Gary).
- Link to v16: https://msgid.link/20260224-unique-ref-v16-0-c21afcb118d3@kernel.org

Changes in v16:
- Simplify pointer to reference cast in `Page::from_raw`.
- Use `NonNull<Page>` rather than `Owned<Page>` for `BorrowedPage` internals.
- Use "convertible to reference" wording when converting pointers to references.
- Fix formatting for `Page::from_raw` docs.
- Leave imports alone when adding safety comment to aref example.
- Use `KBox::into_nonnull` for examples.
- Add patch for `KBox::into_nonnull`.
- Change invariants and safety comments of `Ownable` and make the trait safe.
- Make `Ownable::release` take a mutable reference.
- Fix error handling in example for `Ownable`
- Link to v15: https://msgid.link/20260220-unique-ref-v15-0-893ed86b06cc@kernel.org

Changes in v15:
- Update series with original SoB's.
- Rename `AlwaysRefCounted` in `kernel::usb`.
- Rename `Owned::get_pin_mut` to `Owned::as_pin_mut`.
- Link to v14: https://msgid.link/20260204-unique-ref-v14-0-17cb29ebacbb@kernel.org

Changes in v14:
- Rebase on v6.19-rc7.
- Rewrite cover letter.
- Update documentation and safety comments based on v13 feedback.
- Update commit messages.
- Reorder implementation blocks in owned.rs.
- Update example in owned.rs to use try operator rather than `expect`.
- Reformat use statements.
- Add patch: rust: page: convert to `Ownable`.
- Add patch: rust: implement `ForeignOwnable` for `Owned`.
- Add patch: rust: page: add `from_raw()`.
- Link to v13: https://lore.kernel.org/r/20251117-unique-ref-v13-0-b5b243df1250@pm.me

Changes in v13:
- Rebase onto v6.18-rc1 (Andreas's work).
- Documentation and style fixes contributed by Andreas
- Link to v12: https://lore.kernel.org/r/20251001-unique-ref-v12-0-fa5c31f0c0c4@pm.me

Changes in v12:
-
- Rebase onto v6.17-rc1 (Andreas's work).
- moved kernel/types/ownable.rs to kernel/owned.rs
- Drop OwnableMut, make DerefMut depend on Unpin instead. I understood
  ML discussion as that being okay, but probably needs further scrunity.
- Lots of more documentation changes suggested by reviewers.
- Usage example for Ownable/Owned.
- Link to v11: https://lore.kernel.org/r/20250618-unique-ref-v11-0-49eadcdc0aa6@pm.me

Changes in v11:
- Rework of documentation. I tried to honor all requests for changes "in
  spirit" plus some clearifications and corrections of my own.
- Dropping `SimpleOwnedRefCounted` by request from Alice, as it creates a
  potentially problematic blanket implementation (which a derive macro that
  could be created later would not have).
- Dropping Miguel's "kbuild: provide `RUSTC_HAS_DO_NOT_RECOMMEND` symbol"
  patch, as it is not needed anymore after dropping `SimpleOwnedRefCounted`.
  (I can add it again, if it is considered useful anyway).
- Link to v10: https://lore.kernel.org/r/20250502-unique-ref-v10-0-25de64c0307f@pm.me

Changes in v10:
- Moved kernel/ownable.rs to kernel/types/ownable.rs
- Fixes in documentation / comments as suggested by Andreas Hindborg
- Added Reviewed-by comment for Andreas Hindborg
- Fix rustfmt of pid_namespace.rs
- Link to v9: https://lore.kernel.org/r/20250325-unique-ref-v9-0-e91618c1de26@pm.me

Changes in v9:
- Rebase onto v6.14-rc7
- Move Ownable/OwnedRefCounted/Ownable, etc., into separate module
- Documentation fixes to Ownable/OwnableMut/OwnableRefCounted
- Add missing SAFETY documentation to ARef example
- Link to v8: https://lore.kernel.org/r/20250313-unique-ref-v8-0-3082ffc67a31@pm.me

Changes in v8:
- Fix Co-developed-by and Suggested-by tags as suggested by Miguel and Boqun
- Some small documentation fixes in Owned/Ownable patch
- removing redundant trait constraint on DerefMut for Owned as suggested by Boqun Feng
- make SimpleOwnedRefCounted no longer implement RefCounted as suggested by Boqun Feng
- documentation for RefCounted as suggested by Boqun Feng
- Link to v7: https://lore.kernel.org/r/20250310-unique-ref-v7-0-4caddb78aa05@pm.me

Changes in v7:
- Squash patch to make Owned::from_raw/into_raw public into parent
- Added Signed-off-by to other people's commits
- Link to v6: https://lore.kernel.org/r/20250310-unique-ref-v6-0-1ff53558617e@pm.me

Changes in v6:
- Changed comments/formatting as suggested by Miguel Ojeda
- Included and used new config flag RUSTC_HAS_DO_NOT_RECOMMEND,
  thus no changes to types.rs will be needed when the attribute
  becomes available.
- Fixed commit message for Owned patch.
- Link to v5: https://lore.kernel.org/r/20250307-unique-ref-v5-0-bffeb633277e@pm.me

Changes in v5:
- Rebase the whole thing on top of the Ownable/Owned traits by Asahi Lina.
- Rename AlwaysRefCounted to RefCounted and make AlwaysRefCounted a
  marker trait instead to allow to obtain an ARef<T> from an &T,
  which (as Alice pointed out) is unsound when combined with UniqueRef/Owned.
- Change the Trait design and naming to implement this feature,
  UniqueRef/UniqueRefCounted is dropped in favor of Ownable/Owned and
  OwnableRefCounted is used to provide the functions to convert
  between Owned and ARef.
- Link to v4: https://lore.kernel.org/r/20250305-unique-ref-v4-1-a8fdef7b1c2c@pm.me

Changes in v4:
- Just a minor change in naming by request from Andreas Hindborg,
  try_shared_to_unique() -> try_from_shared(),
  unique_to_shared() -> into_shared(),
  which is more in line with standard Rust naming conventions.
- Link to v3: https://lore.kernel.org/r/Z8Wuud2UQX6Yukyr@mango

---
Andreas Hindborg (2):
      rust: alloc: add `KBox::into_non_null`
      rust: implement `ForeignOwnable` for `Owned`

Asahi Lina (1):
      rust: types: add Ownable/Owned types

Oliver Mangold (2):
      rust: rename `AlwaysRefCounted` to `RefCounted`
      rust: add `OwnableIntoShared` and `OwnableTryFromShared`

 rust/kernel/alloc/kbox.rs        |   9 +
 rust/kernel/auxiliary.rs         |  12 +-
 rust/kernel/block/mq/request.rs  |  19 +-
 rust/kernel/cred.rs              |  18 +-
 rust/kernel/device.rs            |  27 ++-
 rust/kernel/device/property.rs   |  13 +-
 rust/kernel/dma_buf/dma_fence.rs |  11 +-
 rust/kernel/drm/device.rs        |  15 +-
 rust/kernel/drm/gem/mod.rs       |  19 +-
 rust/kernel/drm/gpuvm/mod.rs     |  11 +-
 rust/kernel/drm/gpuvm/vm_bo.rs   |   8 +-
 rust/kernel/fs/file.rs           |  27 ++-
 rust/kernel/fwctl.rs             |  11 +-
 rust/kernel/i2c.rs               |  17 +-
 rust/kernel/lib.rs               |   1 +
 rust/kernel/mm.rs                |  27 ++-
 rust/kernel/mm/mmput_async.rs    |  14 +-
 rust/kernel/opp.rs               |  16 +-
 rust/kernel/owned.rs             | 490 +++++++++++++++++++++++++++++++++++++++
 rust/kernel/pci.rs               |  12 +-
 rust/kernel/pid_namespace.rs     |  17 +-
 rust/kernel/platform.rs          |  12 +-
 rust/kernel/pwm.rs               |  16 +-
 rust/kernel/serdev.rs            |  16 +-
 rust/kernel/sync/aref.rs         | 127 +++++++---
 rust/kernel/task.rs              |  19 +-
 rust/kernel/types.rs             |   7 +
 rust/kernel/usb.rs               |  21 +-
 rust/kernel/workqueue.rs         |   8 +-
 29 files changed, 891 insertions(+), 129 deletions(-)
---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
base-tree: https://github.com/Rust-for-Linux/linux.git xarray-next
change-id: 20250305-unique-ref-29fcd675f9e9

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>



